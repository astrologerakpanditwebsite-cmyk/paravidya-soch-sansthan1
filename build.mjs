import {cpSync,writeFileSync} from 'node:fs'
import {build} from 'esbuild'
cpSync('web','dist',{recursive:true})
import defaults from './supabase-public.json' with {type:'json'}
const {SUPABASE_URL:url=defaults.url,SUPABASE_PUBLISHABLE_KEY:key=defaults.key}=process.env
if(!/^https:\/\/[a-z0-9]+\.supabase\.co$/.test(url))throw Error('Invalid project URL')
if(key && !key.startsWith('sb_publishable_')) throw Error('Only a Supabase publishable key is allowed')
writeFileSync('dist/config.js','window.config='+JSON.stringify({url,key}))
await build({entryPoints:['@supabase/supabase-js'],bundle:true,platform:'browser',format:'esm',outfile:'dist/supabase.js',minify:true})
