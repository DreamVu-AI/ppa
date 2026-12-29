# Signing this apt repository

- Signing key: **DreamVu Packages <packages@dreamvu.ai>**, RSA 4096, fingerprint
  `A988 871D E737 C9A4 3A88  6984 FDC2 4158 C69A 3829`, expires Dec 2031. Public key: `KEY.gpg`.
- The private key lives **only** in GCP Secret Manager (`ppa-signing-key`, project `dv-internal`), with its
  revocation certificate in `ppa-signing-key-revocation`. Never put a private key in this repo.
- Sign in a throwaway keyring (Cloud Shell or CI), then commit only `Release`, `Release.gpg`, `InRelease`:
  `gpg -abs -o Release.gpg Release` and `gpg --clearsign -o InRelease Release`.
- The old key `B0905261C2EB1AFA` leaked in 2022 and is retired. The old address `https://dreamvu.github.io/ppa`
  (served by `DreamVu/dreamvu.github.io`) stays frozen on that key for existing installs.

## Switch an existing machine to the new address and key

```bash
curl -fsSL https://dreamvu-ai.github.io/ppa/KEY.gpg | sudo gpg --dearmor -o /usr/share/keyrings/dreamvu-archive-keyring.gpg
sudo curl -fsSL -o /etc/apt/sources.list.d/dreamvu.list https://dreamvu-ai.github.io/ppa/dreamvu.list
sudo apt-key del B0905261C2EB1AFA 2>/dev/null || true
sudo apt update
```

## Signing in CI

`.github/workflows/sign.yml` rebuilds the index and signs it whenever a `.deb` is pushed to `main`, or by hand
(Actions → sign → Run workflow). It logs in to GCP without a key (workload identity provider
`github-pool/ppa-signing-provider`, which admits only this workflow on `main`) as `ppa-signer@dv-internal`, which can
read only the `ppa-signing-key` secret. Repository variables: `PPA_WIF_PROVIDER`, `PPA_SIGNER`.
