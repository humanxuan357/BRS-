import {randomBytes} from 'node:crypto';
import {writeFileSync,existsSync} from 'node:fs';
import {fileURLToPath} from 'node:url';
const path=fileURLToPath(new URL('../.env',import.meta.url));
if(existsSync(path))throw new Error('.env already exists; preserve existing credentials.');
const secret=()=>randomBytes(24).toString('base64url');
writeFileSync(path,`MYSQL_ROOT_PASSWORD=${secret()}\nDB_MIGRATION_PASSWORD=${secret()}\nDB_PASSWORD=${secret()}\nBSR_ADMIN_PASSWORD=${secret()}\nBSR_DEMO=false\nCOOKIE_SECURE=false\nDOMAIN=\n`,{mode:0o600,flag:'wx'});
console.log('Created .env. Open it locally to obtain the admin password; keep it private.');
