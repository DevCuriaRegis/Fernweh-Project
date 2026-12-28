"""Prepare local, private fresh-schema inputs. No database connection."""
import gzip,hashlib,os,sys
from pathlib import Path
os.umask(0o077)
if len(sys.argv)!=3:sys.exit('database.py PREPARED_TREE NEW_PRIVATE_DIRECTORY')
root,out=map(Path,sys.argv[1:])
rows=Path(__file__).resolve().with_name('database-order.tsv').read_text().splitlines()
if len(rows)!=265:sys.exit('Unexpected plan')
out.mkdir()
for i,row in enumerate(rows,1):
    file,db,expected,path=row.split('\t')
    if db not in ('auth','chars','world','logs') or file!=f'{i:03}-{db}.sql':sys.exit('Invalid sequence')
    if i==170:
        # Schema marker transition used by the pinned InstallFullDB.sh.
        old='content_0741_spillover_core_sync'
        new='content_0156_CDB-4947_dalaran_watcher'
        data=(f'ALTER TABLE db_version DROP COLUMN `{old}`;\n'
              f'ALTER TABLE db_version ADD COLUMN `{new}` bit DEFAULT NULL;\n').encode()
    else:
        data=(root/path).read_bytes()
        if path.endswith('.gz'):data=gzip.decompress(data)
        if db=='auth':
            left=data.index(b'LOCK TABLES `account` WRITE;')
            stop=b'UNLOCK TABLES;'
            data=data[:left]+data[data.index(stop,left)+len(stop):]
    if hashlib.sha256(data).hexdigest()!=expected:sys.exit('Discard incomplete output. Input mismatch: '+path)
    (out/file).write_bytes(data)
(out/'VERIFIED').write_text('265 inputs verified\n')
print('Verified',len(rows),'operator-supplied and generated inputs. No database changes.')
