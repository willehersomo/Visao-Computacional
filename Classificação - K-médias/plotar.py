import matplotlib.pyplot as plt
import numpy as np

# Coordenadas exatas do trabalho
X = np.array([[1, 2], [2, 3], [2, 4], [3, 4], [4, 5], [4, 4], [4, 6], [5, 7], [6, 5]])

# Histórico matemático de migração
iteracoes = [
    {'m1': [2.0, 1.0], 'm2': [4.0, 2.0], 'c1': [0, 1]},
    {'m1': [1.5, 2.5], 'm2': [4.0, 5.0], 'c1': [0, 1, 2]},
    {'m1': [1.67, 3.0], 'm2': [4.33, 5.17], 'c1': [0, 1, 2, 3]},
    {'m1': [2.0, 3.25], 'm2': [4.6, 5.4], 'c1': [0, 1, 2, 3]}
]

for i, it in enumerate(iteracoes):
    plt.figure(figsize=(8, 6))
    
    # Separando os pontos por classe baseados no indice
    c1_pts = X[it['c1']]
    c2_idx = [idx for idx in range(len(X)) if idx not in it['c1']]
    c2_pts = X[c2_idx]
    
    # Plotando os pontos
    plt.scatter(c1_pts[:, 0], c1_pts[:, 1], c='blue', label='Classe 1', s=100)
    plt.scatter(c2_pts[:, 0], c2_pts[:, 1], c='red', label='Classe 2', s=100)
    
    # Plotando os centroides
    plt.scatter(it['m1'][0], it['m1'][1], c='blue', marker='X', s=250, edgecolors='black', label='m1 (Centroide)')
    plt.scatter(it['m2'][0], it['m2'][1], c='red', marker='X', s=250, edgecolors='black', label='m2 (Centroide)')
    
    # Formatacao academica
    plt.title(f'Espaço Multiespectral - Iteração {i+1}')
    plt.xlabel('Eixo X')
    plt.ylabel('Eixo Y')
    plt.grid(True, linestyle='--', alpha=0.6)
    plt.legend()
    
    # Salvando diretamente na pasta
    filename = f'iteracao{i+1}.png'
    plt.savefig(filename, dpi=300, bbox_inches='tight')
    plt.close()
    print(f"{filename} gerado com sucesso!")