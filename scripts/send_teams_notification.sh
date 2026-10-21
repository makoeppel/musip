#!/bin/sh

# Documentation for the message format: https://adaptivecards.microsoft.com/?topic=TextBlock
PRE='{ "type":"message", "attachments":[ { "contentType":"application/vnd.microsoft.card.adaptive", "contentUrl":null, "content":{ "$schema":"http://adaptivecards.io/schemas/adaptive-card.json", "type":"AdaptiveCard", "version":"1.2", "body":[ { "type": "TextBlock", "text": "'
POST='", "color": "Attention" } ] } } ] }'
MESSAGE="$1"
URL='https://default50f89ee2f91047c59913a6ea08928f.11.environment.api.powerplatform.com:443/powerautomate/automations/direct/cu/26/workflows/fe20dc15c5bd482697a852d00009d0ea/triggers/manual/paths/invoke?api-version=1&sp=%2Ftriggers%2Fmanual%2Frun&sv=1.0&sig=lNjLd-5rsOIiMsvc1QVyduPAcgI1JX79qH7EDmAD3P8'

curl -X POST -H 'Content-Type: application/json' -d "${PRE}${MESSAGE}${POST}" "${URL}"
