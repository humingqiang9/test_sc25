import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<MyComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders without crashing with empty props', () => {
    render(<MyComponent />);
    
    // Check that the component renders without crashing
    expect(screen.getByRole('generic', { className: 'my-component' })).toBeInTheDocument();
  });

  test('matches snapshot', () => {
    const { container } = render(<MyComponent title="Snapshot Title" description="Snapshot Description" />);
    expect(container).toMatchSnapshot();
  });
});