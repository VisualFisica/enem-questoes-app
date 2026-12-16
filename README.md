# questoes_enem

Aplicativo de questões do Enem recuperadas via API open source [enem.dev](https://docs.enem.dev/) de [yunger7](https://github.com/yunger7/enem-api)

![Questão sendo respondida exemplo](https://github.com/kauemurakami/enem-questoes-app/blob/main/print_question_app.jpg)

## Getting Started

`flutter pub get`
`flutter run`

## Web and iframe

The GitHub Actions workflow builds and publishes the web app to GitHub Pages.
After the first successful deployment, embed it using this URL:

```html
<iframe
  src="https://visualfisica.github.io/enem-questoes-app/"
  title="Visual Física - Questões ENEM"
  width="100%"
  height="720"
  style="border: 0"
  loading="lazy"
></iframe>
```

## Publishing with GitHub Pages

The workflow at `.github/workflows/deploy-pages.yml` builds and publishes the
web app whenever code is pushed to `main` or `master` and enables Pages
automatically. If repository settings prevent that, select
**Settings > Pages > Build and deployment > Source > GitHub Actions**.
The first successful workflow run will publish the app at
`https://OWNER.github.io/REPOSITORY/`.

Use that published URL as the `src` of the iframe above. The workflow sets the
Flutter base path automatically for both repository Pages sites and
`OWNER.github.io` sites.
