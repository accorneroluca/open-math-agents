"""Verify that the maximal possible half-span cannot exceed the recorded value."""
from prefix_ten import primes,wheel,children,reflected
states=wheel()
for p in primes(211):
    if p<17:continue
    states={reflected(c) for s in states for c in children(s,p) if c.bit_length()-1>4423}
    print(p,len(states),max((s.bit_length()-1 for s in states),default=4423),flush=True)
    if not states:
        print('PROVED S(10) <= 8846');break
    if len(states)>12000:print('LIMIT');break
