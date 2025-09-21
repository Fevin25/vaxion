#!/usr/bin/env python3
import subprocess
import sys
import os

def run_makemigrations():
    """Run makemigrations with automatic responses"""
    try:
        # Use Popen to handle interactive input
        process = subprocess.Popen(
            [sys.executable, 'manage.py', 'makemigrations'],
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            cwd=os.getcwd()
        )
        
        # Send automatic responses
        responses = "1\n1\n\n"  # 1 for unique field, 1 for one-off default, Enter for timezone.now
        stdout, stderr = process.communicate(input=responses, timeout=30)
        
        print("STDOUT:", stdout)
        if stderr:
            print("STDERR:", stderr)
            
        return process.returncode == 0
        
    except subprocess.TimeoutExpired:
        process.kill()
        print("Makemigrations timed out")
        return False
    except Exception as e:
        print(f"Error running makemigrations: {e}")
        return False

def run_migrate():
    """Run migrate command"""
    try:
        result = subprocess.run(
            [sys.executable, 'manage.py', 'migrate'],
            capture_output=True,
            text=True,
            timeout=60
        )
        
        print("STDOUT:", result.stdout)
        if result.stderr:
            print("STDERR:", result.stderr)
            
        return result.returncode == 0
        
    except Exception as e:
        print(f"Error running migrate: {e}")
        return False

if __name__ == "__main__":
    print("Starting automatic Django migrations...")
    
    # Run makemigrations
    print("Running makemigrations...")
    if run_makemigrations():
        print("✓ Makemigrations successful!")
        
        # Run migrate
        print("Running migrate...")
        if run_migrate():
            print("✓ Migration successful!")
        else:
            print("✗ Migration failed!")
    else:
        print("✗ Makemigrations failed!")
    
    print("Migration process completed.")