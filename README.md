# Qwen3 no pendrive com llamafile

Rodar **Qwen3** (modelo GGUF) no **Windows** a partir de um **pendrive USB**, com interface web do **llamafile** — sem instalar Python nem configurar ambiente.

Este repositório traz apenas os **atalhos** (`.bat`) e um notebook **opcional** para Google Colab. Os ficheiros grandes (**modelo** e **llamafile**) você baixa pelos links abaixo.

---

## O que você vai ter no pendrive

```
E:\   (ou letra do seu USB)
├── Iniciar.bat              ← duplo clique (Qwen3-4B Thinking)
├── Iniciar-8B.bat           ← opcional (Qwen3-8B)
├── llamafile-0.10.3.exe     ← você baixa (passo 2)
└── qwen3-4b-thinking-2507-q4_k_m.gguf   ← você baixa (passo 3)
```

Depois de iniciar: abra no navegador **http://127.0.0.1:8081**

---

## Requisitos

| Item | Mínimo recomendado |
|------|-------------------|
| Sistema | Windows 10 ou 11 (64 bits) |
| GPU | NVIDIA com drivers atualizados (para `-ngl 99`) |
| RAM | 8 GB+ (16 GB confortável para o 4B) |
| Espaço no USB | ~4 GB (4B) ou ~6 GB (8B + llamafile) |
| Internet | Só para **baixar** modelo e llamafile (uso local depois) |

Sem GPU o llamafile ainda pode rodar em CPU, mas fica **bem mais lento**.

---

## Passo a passo — pendrive (Windows)

### Passo 1 — Copiar os atalhos para o pendrive

1. Insira o pendrive (ex.: `E:\`).
2. Copie a pasta [`pendrive/`](pendrive/) deste repositório para a **raiz** do USB.
3. Você deve ficar com:
   - `E:\Iniciar.bat`
   - `E:\Iniciar-8B.bat`

### Passo 2 — Baixar o llamafile

1. Abra a release oficial:  
   **https://github.com/mozilla-ai/llamafile/releases/tag/0.10.3**
2. Em **Assets**, baixe o ficheiro **`llamafile-0.10.3`** (Windows; ~305 MB).
3. Renomeie para **`llamafile-0.10.3.exe`** (adicione `.exe` se o Windows não fizer sozinho).
4. Copie para a **raiz do pendrive** (`E:\llamafile-0.10.3.exe`).

Link directo de download:  
https://github.com/mozilla-ai/llamafile/releases/download/0.10.3/llamafile-0.10.3

### Passo 3 — Baixar o modelo GGUF (4B Thinking — padrão)

O `Iniciar.bat` espera este nome de ficheiro:

**`qwen3-4b-thinking-2507-q4_k_m.gguf`**

1. Abra o repositório no Hugging Face:  
   **https://huggingface.co/elichen-skymizer/Qwen3-4B-Thinking-2507-Q4_K_M-GGUF**
2. Na aba **Files and versions**, baixe **`qwen3-4b-thinking-2507-q4_k_m.gguf`** (~2,5 GB).
3. Copie para a **raiz do pendrive** (mesma pasta do `.bat` e do `.exe`).

> **Modelo original (referência):** [Qwen/Qwen3-4B-Thinking-2507](https://huggingface.co/Qwen/Qwen3-4B-Thinking-2507)  
> O ficheiro acima é uma conversão GGUF Q4_K_M compatível com llama.cpp / llamafile.

### Passo 4 — (Opcional) Modelo 8B

Só se for usar `Iniciar-8B.bat`:

1. Repositório: **https://huggingface.co/Qwen/Qwen3-8B-GGUF**
2. Ficheiro: **`qwen3-8b-q4_k_m.gguf`** (~5 GB)
3. Coloque na raiz do pendrive.

### Passo 5 — Primeira execução

1. **Duplo clique** em `Iniciar.bat`.
2. Espere 2–5 minutos na primeira vez (carrega o modelo da USB).
3. Quando aparecer algo como **server listening** ou **HTTP server listening**, abra:  
   **http://127.0.0.1:8081**
4. Use o chat na interface web (igual ao llama.cpp server).

Se a janela fechar com erro, leia a mensagem no terminal. O `pause` no final mantém a janela aberta para você ver o erro.

### Passo 6 — Uso no dia a dia

1. Conecte o pendrive.
2. Duplo clique em `Iniciar.bat`.
3. Abra **http://127.0.0.1:8081** no Chrome ou Edge.

Não precisa de internet depois que modelo e llamafile já estão no USB.

---

## O que cada ficheiro faz

| Ficheiro | Função |
|----------|--------|
| `Iniciar.bat` | Sobe o servidor com **Qwen3-4B Thinking**, contexto 8192, GPU (`-ngl 99`), modo raciocínio (`--reasoning auto`) |
| `Iniciar-8B.bat` | Mesma coisa com **Qwen3-8B** (mais pesado) |
| `llamafile-0.10.3.exe` | Motor + interface web (não vai no Git — você baixa) |
| `*.gguf` | Pesos do modelo (não vai no Git — você baixa) |

---

## Parâmetros do `Iniciar.bat` (referência)

```bat
llamafile-0.10.3.exe --server
  -m qwen3-4b-thinking-2507-q4_k_m.gguf
  -c 8192          rem contexto
  -ngl 99          rem camadas na GPU
  -t 6             rem threads CPU
  --no-warmup
  --no-mmap        rem útil em USB
  --port 8081
  --reasoning auto rem modelo "thinking"
```

Se o nome do seu `.gguf` for diferente, edite a linha `-m` no `.bat` ou renomeie o ficheiro.

---

## Problemas comuns (pendrive)

| Sintoma | O que tentar |
|---------|----------------|
| Janela fecha rápido | Rode o `.bat` de novo e leia o erro; confirme `.exe` e `.gguf` na mesma pasta |
| Página não abre | Espere o servidor carregar; URL exacta: `http://127.0.0.1:8081` |
| Muito lento | Normal em CPU; confirme drivers NVIDIA e `-ngl 99` |
| Erro de GPU | Atualize driver NVIDIA; ou edite o `.bat` e use `-ngl 0` (só CPU) |
| Nome do modelo | O `-m` no `.bat` tem de coincidir **exactamente** com o nome do ficheiro |

---

## Google Colab (opcional)

A pasta [`colab/`](colab/) tem o notebook **`Qwen3_Colab_llamafile.ipynb`** para experimentar na nuvem.

**Limitações importantes:**

- Não usa o `.exe` do pendrive (Linux + `bash llamafile`).
- GPU no Colab com llamafile é **instável**; o notebook usa **CPU** por defeito (`USE_GPU = False`).
- Para abrir no telemóvel/outro PC enquanto a sessão está activa, use a célula **7B** (cloudflared), não o link `colab.dev`.

Para **GPU + interface llamafile**, o pendrive no Windows continua a melhor opção.

---

## Links úteis

| Recurso | URL |
|---------|-----|
| llamafile 0.10.3 | https://github.com/mozilla-ai/llamafile/releases/tag/0.10.3 |
| Qwen3-4B Thinking GGUF Q4_K_M | https://huggingface.co/elichen-skymizer/Qwen3-4B-Thinking-2507-Q4_K_M-GGUF |
| Qwen3-8B GGUF Q4_K_M | https://huggingface.co/Qwen/Qwen3-8B-GGUF |
| Modelo base 4B Thinking | https://huggingface.co/Qwen/Qwen3-4B-Thinking-2507 |
| Documentação llamafile | https://mozilla-ai.github.io/llamafile/ |

---

## Licença e modelos

- Scripts deste repositório: uso livre para aprendizado e uso pessoal.
- **llamafile:** licença do projeto [mozilla-ai/llamafile](https://github.com/mozilla-ai/llamafile).
- **Qwen3:** ver licença em [Qwen/Qwen3-4B-Thinking-2507](https://huggingface.co/Qwen/Qwen3-4B-Thinking-2507) e repositórios GGUF indicados acima.

---

## Estrutura do repositório

```
qwen3-pendrive-llamafile/
├── README.md                 ← este guia
├── pendrive/
│   ├── Iniciar.bat
│   └── Iniciar-8B.bat
└── colab/
    └── Qwen3_Colab_llamafile.ipynb
```

Ficheiros **não** incluídos no Git (baixe você mesmo): `*.gguf`, `llamafile-0.10.3.exe`.
