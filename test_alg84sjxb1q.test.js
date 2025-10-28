import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with the correct name', () => {
    const mockClick = jest.fn();
    render(<MyComponent name="John" onClick={mockClick} />);
    
    expect(screen.getByText(/Hello, John!/i)).toBeInTheDocument();
    expect(screen.getByText(/Click me/i)).toBeInTheDocument();
  });

  test('calls onClick when button is clicked', () => {
    const mockClick = jest.fn();
    render(<MyComponent name="Jane" onClick={mockClick} />);
    
    const button = screen.getByText(/Click me/i);
    fireEvent.click(button);
    
    expect(mockClick).toHaveBeenCalledTimes(1);
  });

  test('displays different names correctly', () => {
    const { rerender } = render(<MyComponent name="Alice" onClick={jest.fn()} />);
    
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
    
    rerender(<MyComponent name="Bob" onClick={jest.fn()} />);
    expect(screen.getByText(/Hello, Bob!/i)).toBeInTheDocument();
  });
});