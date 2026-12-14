set -eu
node --version
npm --version
node_modules/.bin/tsc --version
uname -sm
sha256sum tsconfig.json src/react-hook-form/useRhfImageFieldAdapter.ts /inputs/change.tgz
node_modules/.bin/tsc --traceResolution --listFilesOnly > /tmp/resolution.txt
awk '/Resolving module .react-hook-form. from .*useRhfImageFieldAdapter.ts/ {found=1; print}
     found && /Module name .react-hook-form. was successfully resolved/ {print; exit}' /tmp/resolution.txt
cd node_modules/react-hook-form/dist
sha256sum index.d.ts fieldArray.d.ts types/fieldArray.d.ts
grep -E "^export .*from './(fieldArray|types)'" index.d.ts
grep -E '^(declare const FieldArray|type FieldArray<|export .*FieldArray)' fieldArray.d.ts
grep '^export type FieldArray<' types/fieldArray.d.ts
