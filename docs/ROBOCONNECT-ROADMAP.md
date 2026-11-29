# FNS RoboConnect — implementation roadmap

## Product scope
A multi-tenant business communications platform with a responsive web dashboard and Android companion app. Initial workspaces: FNS TRADER'S and Sheraz Medical & General Store. The product is intended for the owner's businesses and future customer companies.

## Current foundation (prototype)
- Responsive web dashboard at web/index.html.
- Flutter Android app in lib/main.dart.
- FastAPI webhook foundation in backend/.
- GitHub Actions workflow for Android release APK.
- GitHub Pages workflow for the web prototype.

The dashboard is a UI prototype only. It does not yet place/receive calls, send WhatsApp messages, record audio, authenticate users, or persist CRM data.

## Delivery stages
1. Foundation UI: Web dashboard, Android shell, navigation and module placeholders.
2. Backend and security: Authentication, tenant isolation, database, audit trail, secrets management, role permissions and API tests.
3. Telephony: Select a provider that supports the required Pakistan calling route, SIP/voice webhooks, caller ID, call forwarding, KYC and pricing. Test with a separate test number before touching the owner's number.
4. AI voice: Urdu, Roman Urdu and English speech recognition and a female voice; disclosure that the caller is speaking to an AI; safe human-escalation workflow.
5. IVR and dialer: Consent-aware campaigns, contact import, time windows, opt-out and rate limits; IVR routing.
6. Recording and analytics: Recording notice/consent, access controls, retention/deletion policy and call reports.
7. WhatsApp: Official Meta WhatsApp Business Platform onboarding and number eligibility review. Do not migrate or alter the owner's normal WhatsApp Messenger account without explicit approval.
8. Commercial SaaS: Company onboarding, tenant separation, plans, billing, usage metering, support and admin controls.
9. Production release: Security review, provider testing, failure handling, APK and web deployment.

## Safety and launch gates
- Never commit API keys, tokens, passwords, webhook secrets or .env files.
- Do not activate real outbound campaigns without lawful consent, opt-out and calling-hour controls.
- Clearly identify the AI as automated.
- Do not record calls without suitable notice and lawful basis.
- Do not invent inventory, prices, medical advice or customer/order facts.
- A call cannot be transferred to the same number currently receiving it; configure a different owner/agent destination or send an owner alert.
- No live integration is represented as active until a real end-to-end test succeeds.
