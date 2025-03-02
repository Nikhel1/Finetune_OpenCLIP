
# **Fine-Tuning OpenCLIP on Radio Galaxies**

Welcome to an open-source implementation of OpenAI's [CLIP](https://arxiv.org/abs/2103.00020) (Contrastive Language-Image Pre-training).

This repository builds upon the work of Cherti et al. (2022) ([arXiv:2212.07143](https://arxiv.org/abs/2212.07143)), where several models were trained on diverse datasets, including [LAION-400M](https://arxiv.org/abs/2111.02114), [LAION-2B](https://arxiv.org/abs/2210.08402), and [DataComp-1B](https://arxiv.org/abs/2304.14108). Their scaling properties were extensively studied in the paper **"Reproducible Scaling Laws for Contrastive Language-Image Learning"** ([arXiv:2212.07143](https://arxiv.org/abs/2212.07143)).

This repository adapts OpenCLIP to fine-tune on radio galaxy datasets, enabling efficient classification and retrieval of complex radio sources.

See the OpenCLIP repository here: https://github.com/mlfoundations/open_clip
---

## **Installation**

To set up the environment, follow these steps:

### **1. Create a Virtual Environment**

```bash
python3 -m venv .env
source .env/bin/activate
pip install -U pip
```

### **2. Install OpenCLIP for Training**

```bash
pip install 'open_clip_torch[training]'
```

### **Development Setup**

For contributing or making modifications:

1. Clone the OpenCLIP repository
2. Navigate to the folder and run:

```bash
make install
```

Make sure to install PyTorch following the instructions at [PyTorch Installation Guide](https://pytorch.org/get-started/locally/).

To install dependencies for training, run:

```bash
make install-training
```

---

## **Fine-Tuning OpenCLIP**

To fine-tune OpenCLIP on **RadioGalaxyNET** ([arXiv:2312.00306](https://arxiv.org/abs/2312.00306)), first prepare the dataset using a CSV-based format.

### **Training Configuration**

OpenCLIP provides various configurable parameters. To view all available options, run:

```bash
python -m training.main --help
```

For fine-tuning, the key modifications compared to pre-training are:

```bash
--coca-contrastive-loss-weight 0
--coca-caption-loss-weight 1
```

These settings ensure that the model only trains on the contrastive loss function.

To finetune using bash script:
```
cd src
sbatch run.sbatch
```
Change the locations of the directories in the file.
---

## **Usage**

The fine-tuned OpenCLIP model for radio galaxies can be utilized for various tasks such as:

- **Classification**: Classify radio sources into different categories (e.g., starburst radio ring galaxies, ORCs).
- **Retrieval**: Retrieve similar radio galaxy images from the query dataset.

You can run the model with the following command:

```bash
python -m training.main --dataset_path <your_dataset_path> --finetuned_model <path_to_finetuned_model>
```

---

## **Resources**

- The fine-tuned models, EMU survey radio source embeddings, and catalogue metadata are available within `main.py`.
- The RadioSource datasets for fine-tuning can be accessed via the following link: [Dataset](https://doi.org/10.25919/btk3-vx79).
- The search engine for querying the models is available at: [EMU Search Engine](https://askap-emuse.streamlit.app/).

You can also run the search engine locally by cloning the repository and following the instructions provided in the repository:

```bash
git clone https://github.com/Nikhel1/EMUSE.git
cd EMUSE
streamlit run main.py
```

---

## **Contributing**

Feel free to fork the repository and submit pull requests if you wish to contribute. Make sure to follow the coding standards and include relevant tests for new features or fixes.

---

## **License**

This project has an open-source license - see the [LICENSE](LICENSE) file for details.

---

## **Acknowledgements**

- OpenCLIP for providing the framework and pre-trained models.
- Cherti et al. (2022) for their work on reproducible scaling laws for contrastive language-image learning.
- The RadioGalaxyNET dataset for providing a comprehensive collection of radio galaxy images.

---

By fine-tuning OpenCLIP on radio galaxy datasets, this project contributes to advancing machine learning applications in **radio astronomy**, making it easier to classify and retrieve complex radio sources.


If you found this repository useful, consider citing all previous work that this repository is based on:
```bibtex
@software{ilharco_gabriel_2021_5143773,
  author       = {Ilharco, Gabriel and
                  Wortsman, Mitchell and
                  Wightman, Ross and
                  Gordon, Cade and
                  Carlini, Nicholas and
                  Taori, Rohan and
                  Dave, Achal and
                  Shankar, Vaishaal and
                  Namkoong, Hongseok and
                  Miller, John and
                  Hajishirzi, Hannaneh and
                  Farhadi, Ali and
                  Schmidt, Ludwig},
  title        = {OpenCLIP},
  month        = jul,
  year         = 2021,
  note         = {If you use this software, please cite it as below.},
  publisher    = {Zenodo},
  version      = {0.1},
  doi          = {10.5281/zenodo.5143773},
  url          = {https://doi.org/10.5281/zenodo.5143773}
}
```

```bibtex
@inproceedings{cherti2023reproducible,
  title={Reproducible scaling laws for contrastive language-image learning},
  author={Cherti, Mehdi and Beaumont, Romain and Wightman, Ross and Wortsman, Mitchell and Ilharco, Gabriel and Gordon, Cade and Schuhmann, Christoph and Schmidt, Ludwig and Jitsev, Jenia},
  booktitle={Proceedings of the IEEE/CVF Conference on Computer Vision and Pattern Recognition},
  pages={2818--2829},
  year={2023}
}
```

```bibtex
@inproceedings{Radford2021LearningTV,
  title={Learning Transferable Visual Models From Natural Language Supervision},
  author={Alec Radford and Jong Wook Kim and Chris Hallacy and A. Ramesh and Gabriel Goh and Sandhini Agarwal and Girish Sastry and Amanda Askell and Pamela Mishkin and Jack Clark and Gretchen Krueger and Ilya Sutskever},
  booktitle={ICML},
  year={2021}
}
```

```bibtex
@inproceedings{schuhmann2022laionb,
  title={{LAION}-5B: An open large-scale dataset for training next generation image-text models},
  author={Christoph Schuhmann and
          Romain Beaumont and
          Richard Vencu and
          Cade W Gordon and
          Ross Wightman and
          Mehdi Cherti and
          Theo Coombes and
          Aarush Katta and
          Clayton Mullis and
          Mitchell Wortsman and
          Patrick Schramowski and
          Srivatsa R Kundurthy and
          Katherine Crowson and
          Ludwig Schmidt and
          Robert Kaczmarczyk and
          Jenia Jitsev},
  booktitle={Thirty-sixth Conference on Neural Information Processing Systems Datasets and Benchmarks Track},
  year={2022},
  url={https://openreview.net/forum?id=M3Y74vmsMcY}
}
```
