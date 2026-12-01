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
-- Listed explicitly (not 'client/**.lua') so the optional FFT hooks load once, last.
-- They return immediately unless fft_kora_hooks is true.
client_scripts {
    'client/client.lua',
    'client/fft_hooks.lua'
}
server_script 'server/**.lua'

-- kora_qa: Gherkin test scenarios (converted legacy tests), see [kora]/kora_qa/README.md
qa_feature '.workspace/qa/*.feature'

