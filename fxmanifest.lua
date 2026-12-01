fx_version 'cerulean'
name 'kora_scoreboard'
game 'gta5'
lua54 'yes'
author 'Kora'
description 'Server scoreboard and police-gated activity status, built on the kora_lib AppShell'
version '1.0.0'

dependency 'kora_lib'
dependency 'kora_core'

shared_script {
    '@kora_lib/init.lua',
    'shared/config.lua'
}
files {
    'locales/*.lua',
}
client_script 'client/**.lua'
-- Optional FFT hooks: returns immediately unless fft_kora_hooks is true.
client_script 'client/fft_hooks.lua'
server_script 'server/**.lua'

-- kora_qa: Gherkin test scenarios (converted legacy tests), see [kora]/kora_qa/README.md
qa_feature '.workspace/qa/*.feature'

server_script 'server/kora_versioncheck.lua'
