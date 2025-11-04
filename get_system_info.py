#!/usr/bin/env python3
"""
Script Python para obter informações do sistema e salvar em um arquivo com nome aleatório.
Funciona como uma alternativa à função PowerShell solicitada.
"""

import platform
import psutil
import os
import random
import string
from datetime import datetime


def get_system_info():
    """Obtém informações do sistema e salva em um arquivo com nome aleatório."""
    
    # Obtém informações do sistema
    system_info = {
        'hostname': platform.node(),
        'username': os.environ.get('USER') or os.environ.get('USERNAME', 'Unknown'),
        'os': platform.system(),
        'os_version': platform.version(),
        'platform': platform.platform(),
        'processor': platform.processor(),
        'architecture': platform.architecture()[0],
        'machine': platform.machine(),
        'total_memory': psutil.virtual_memory().total,
        'available_memory': psutil.virtual_memory().available,
        'used_memory': psutil.virtual_memory().used,
        'memory_percentage': psutil.virtual_memory().percent,
        'cpu_count': psutil.cpu_count(),
        'cpu_percent': psutil.cpu_percent(interval=1),
        'disk_usage': {partition.mountpoint: {
            'total': psutil.disk_usage(partition.mountpoint).total,
            'used': psutil.disk_usage(partition.mountpoint).used,
            'free': psutil.disk_usage(partition.mountpoint).free,
            'percentage': psutil.disk_usage(partition.mountpoint).percent
        } for partition in psutil.disk_partitions()},
        'boot_time': datetime.fromtimestamp(psutil.boot_time()).isoformat()
    }
    
    # Gera um nome de arquivo aleatório com timestamp
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    random_filename = f"SystemInfo_{timestamp}_{random_suffix}.txt"
    
    # Caminho completo do arquivo
    file_path = os.path.join(os.getcwd(), random_filename)
    
    # Escreve as informações no arquivo
    with open(file_path, 'w', encoding='utf-8') as f:
        for key, value in system_info.items():
            f.write(f"{key}: {value}\n")
    
    print(f"Informações do sistema salvas em: {file_path}")
    
    # Retorna o caminho do arquivo
    return file_path


if __name__ == "__main__":
    get_system_info()