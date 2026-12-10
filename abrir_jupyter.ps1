# Abre o notebook no Jupyter usando o env "tf" do Anaconda, com a GPU habilitada.
# Uso: clique com o botao direito > "Executar com o PowerShell", ou rode:  & .\abrir_jupyter.ps1
$envDir = 'G:\Anaconda\envs\tf'
# Equivale a "conda activate tf": coloca as DLLs do CUDA/cuDNN no PATH
$env:PATH = "$envDir;$envDir\Library\bin;$envDir\Scripts;$env:PATH"
$env:CONDA_PREFIX = $envDir
Set-Location $PSScriptRoot
& "$envDir\python.exe" -m notebook "Transfer_Learning_completo.ipynb" --port 8888
