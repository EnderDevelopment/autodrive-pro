let options = [];
let values = {};

document.getElementById('closeBtn').addEventListener('click', () => post('close'));
document.getElementById('applyBtn').addEventListener('click', () => post('apply', values));
document.getElementById('resetBtn').addEventListener('click', () => post('reset'));

function post(name, data = {}) {
  fetch(`https://${GetParentResourceName()}/${name}`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(data)
  });
}

window.addEventListener('message', (e) => {
  const d = e.data;
  if (d.action === 'open') {
    options = d.options || [];
    document.getElementById('vehName').textContent = d.vehicleName || 'Vehicle';
    render();
    document.getElementById('tablet').classList.remove('hidden');
  } else if (d.action === 'close') {
    document.getElementById('tablet').classList.add('hidden');
  }
});

function render() {
  const box = document.getElementById('sliders');
  box.innerHTML = '';
  values = {};
  options.forEach(opt => {
    values[opt.key] = opt.default != null ? opt.default : opt.min;
    const row = document.createElement('div');
    row.className = 'row';
    row.innerHTML = `
      <label>${opt.label} <span class="val" id="v_${opt.key}">${values[opt.key]}</span></label>
      <input type="range" min="${opt.min}" max="${opt.max}" step="${opt.step}" value="${values[opt.key]}" id="s_${opt.key}">
    `;
    box.appendChild(row);
    document.getElementById(`s_${opt.key}`).addEventListener('input', (e) => {
      values[opt.key] = opt.isInt ? parseInt(e.target.value) : parseFloat(e.target.value);
      document.getElementById(`v_${opt.key}`).textContent = values[opt.key];
    });
  });
}

document.addEventListener('keydown', (e) => {
  if (e.key === 'Escape') post('close');
});
