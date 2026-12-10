# Transfer Learning: Gatos vs Cachorros

Classificador de gatos e cachorros que compara uma CNN treinada do zero com **transfer learning usando a VGG16** pré-treinada na ImageNet. No fim, testa o modelo com fotos dos pets dos meus amigos.

| Modelo | Acurácia no teste |
|---|---|
| CNN treinada do zero | ~73-75% |
| VGG16 + transfer learning | ~98% |
| Fotos dos pets dos amigos (VGG16) | quase todas certas; a Nutella (lulu marrom) vira "gato" |

## Estrutura

```
transfer-learning-gatos-cachorros/
├── Transfer_Learning_completo.ipynb   # notebook principal
├── abrir_jupyter.ps1                  # abre o notebook no env "tf" com GPU
├── README.md
├── arquivo/
│   └── Transfer_Learning_original.ipynb   # versão original, antes das correções
└── data/
    ├── kagglecatsanddogs_5340.zip     # dataset (fora do git: baixado pelo notebook)
    ├── PetImages/                     # amostra extraída (fora do git: gerada pelo notebook)
    └── animaisdosmeusamigos/          # fotos dos pets dos amigos (nome do arquivo = nome do pet)
```

## Dataset

[Microsoft Cats vs Dogs](https://www.microsoft.com/en-us/download/details.aspx?id=54765): 25 mil fotos, cerca de 825 MB. Ele não está no repositório; na primeira execução, o notebook baixa o zip para `data/`.

## Como rodar

**Localmente (GPU):** rode `abrir_jupyter.ps1` (botão direito → *Executar com o PowerShell*) e depois *Run → Run All Cells*. Leva uns 5 minutos na RTX 3050.

Ambiente: Anaconda, env `tf`, com Python 3.10, TensorFlow 2.10.1 (pip), CUDA 11.2 e cuDNN 8.1 (conda-forge). A GPU só é usada com o env ativado (`conda activate tf`) ou pelo script.

**No Google Colab:** abra o notebook pelo GitHub (*Arquivo → Abrir notebook → GitHub*) e escolha o ambiente com GPU T4. O dataset é baixado automaticamente, e a seção dos pets pede o upload das fotos.

## Adicionar mais pets

Coloque as fotos (`.jpg`, `.jpeg` ou `.png`) em `data/animaisdosmeusamigos/` e rode o notebook de novo. O nome do arquivo vira o nome mostrado na imagem.
