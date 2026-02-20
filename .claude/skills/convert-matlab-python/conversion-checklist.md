# MATLAB → Python Conversion Checklist

Use this checklist when converting each MATLAB file to Python.

## Structural Changes

- [ ] Replace `function [out1, out2] = name(in1, in2)` with `def name(in1, in2):` returning a tuple
- [ ] Replace `end` block terminators with proper Python indentation
- [ ] Replace `%` comments with `#` comments
- [ ] Replace `fprintf(...)` with `print(f"...")` or `print(...)`
- [ ] Replace `error(...)` with `raise ValueError(...)`
- [ ] Add `if __name__ == '__main__':` guard for scripts

## Indexing (Critical!)

- [ ] Convert all 1-based indices to 0-based
- [ ] `1:n` → `range(n)` or `np.arange(n)` (MATLAB inclusive, Python exclusive)
- [ ] `A(i,j)` → `A[i-1, j-1]` (adjust indices)
- [ ] `A(end)` → `A[-1]`
- [ ] `A(2:end)` → `A[1:]`

## Array Operations

- [ ] `zeros(m,n)` → `np.zeros((m, n))`
- [ ] `ones(m,n)` → `np.ones((m, n))`
- [ ] `linspace(a,b,n)` → `np.linspace(a, b, n)`
- [ ] `length(x)` → `len(x)` or `x.shape[0]`
- [ ] `size(A,1)` → `A.shape[0]`, `size(A,2)` → `A.shape[1]`
- [ ] `A'` (transpose) → `A.T`
- [ ] `norm(x)` → `np.linalg.norm(x)`
- [ ] Column vectors `x(:)` → `x.ravel()` or `x.flatten()`

## Element-wise Operations

- [ ] `.*` → `*` (NumPy default)
- [ ] `./` → `/`
- [ ] `.^` → `**`
- [ ] Matrix multiply `A*B` → `A @ B` (or `np.dot(A, B)`)

## Sparse Matrices

- [ ] `sparse(row, col, val, m, n)` → `scipy.sparse.coo_matrix((val, (row, col)), shape=(m, n))`
- [ ] Note: MATLAB sparse indices are 1-based, Python are 0-based
- [ ] `K\F` → `scipy.sparse.linalg.spsolve(K.tocsr(), F)`
- [ ] `full(K)` → `K.toarray()`

## Random Numbers

- [ ] `rand(m,n)` → `np.random.rand(m, n)`
- [ ] `randn(m,n)` → `np.random.randn(m, n)`
- [ ] `rand('state', seed)` → `np.random.seed(seed)`

## Periodic Boundary Conditions

- [ ] `mod(x, L)` → `np.mod(x, L)` or `x % L`
- [ ] `round(x)` → `np.round(x)` (but be careful: MATLAB rounds 0.5 away from zero, NumPy rounds to even)

## Plotting

- [ ] `figure; plot(...)` → `fig, ax = plt.subplots(); ax.plot(...)`
- [ ] `xlabel(...)` → `ax.set_xlabel(...)`
- [ ] `title(...)` → `ax.set_title(...)`
- [ ] `legend(...)` → `ax.legend(...)`
- [ ] `print('-dpng', 'file.png')` → `fig.savefig('file.png', dpi=150, bbox_inches='tight')`

## Testing

- [ ] `assert(condition)` → `assert condition` or use `np.testing.assert_allclose()`
- [ ] Test harness → pytest functions: `def test_name():`
