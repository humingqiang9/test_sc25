import sys
try:
    import torch
    print("PyTorch imported successfully")
    print(f"PyTorch version: {torch.__version__}")
    print(f"CUDA available: {torch.cuda.is_available()}")
    
    # Test creating a simple tensor
    x = torch.randn(2, 2)
    print(f"Created tensor: {x}")
    
    # Test creating a simple model
    model = torch.nn.Linear(2, 1)
    print("Model created successfully")
    
    # Test forward pass
    output = model(x)
    print(f"Output: {output}")
    
except ImportError as e:
    print(f"Import error: {e}")
    sys.exit(1)
except Exception as e:
    print(f"Other error: {e}")
    sys.exit(1)