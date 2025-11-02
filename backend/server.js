const express = require('express');
const cors = require('cors');
const fs = require('fs');
const path = require('path');

const app = express();
const PORT = 3001;

app.use(cors());
app.use(express.json());

// Load and parse Prolog knowledge base directly
let knowledgeBase = {};
let categories = {};
let tips = {};

function loadKnowledgeBase() {
  try {
    const kbPath = path.join(__dirname, 'knowledge_base.pl');
    const content = fs.readFileSync(kbPath, 'utf8');
    
    // Parse first_aid facts
    const firstAidRegex = /first_aid\(([^,]+),\s*\[([^\]]+)\],\s*\[([^\]]+)\]/g;
    let match;
    while ((match = firstAidRegex.exec(content)) !== null) {
      const condition = match[1].trim();
      const signs = match[2].split(',').map(s => s.trim().replace(/'/g, ''));
      const steps = match[3].split(',').map(s => s.trim().replace(/'/g, ''));
      knowledgeBase[condition] = { signs, steps };
    }
    
    // Parse categories
    const categoryRegex = /category\((\d+),\s*(\w+),\s*\[([^\]]+)\]/g;
    while ((match = categoryRegex.exec(content)) !== null) {
      const id = parseInt(match[1]);
      const name = match[2];
      const conditions = match[3].split(',').map(c => c.trim());
      categories[id] = { name, conditions };
    }
    
    console.log('Knowledge base loaded:', Object.keys(knowledgeBase).length, 'conditions');
  } catch (error) {
    console.error('Error loading knowledge base:', error);
  }
}

// Check if condition requires immediate emergency call
function isEmergency(condition) {
  const emergencyConditions = [
    'heart_attack', 'cardiac_arrest', 'stroke', 'severe_bleeding', 
    'anaphylaxis', 'heatstroke', 'snake_bite', 'head_injury',
    'penetrating_chest_wound', 'drowning', 'electrocution', 'burns_major', 'fracture'
  ];
  return emergencyConditions.includes(condition);
}

loadKnowledgeBase();

// Get first aid information for a condition
app.get('/api/first-aid/:condition', (req, res) => {
  try {
    const condition = req.params.condition;
    const data = knowledgeBase[condition];
    
    if (data) {
      res.json({
        condition,
        signs: data.signs,
        steps: data.steps,
        critical: isEmergency(condition)
      });
    } else {
      res.status(404).json({ error: 'Condition not found' });
    }
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});



// Get all categories
app.get('/api/categories', (req, res) => {
  try {
    const categoryList = Object.entries(categories).map(([id, data]) => ({
      id: parseInt(id),
      name: data.name.charAt(0).toUpperCase() + data.name.slice(1).replace('_', ' & '),
      conditions: data.conditions
    }));
    
    res.json(categoryList);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Get tips
app.get('/api/tips', (req, res) => {
  try {
    const tipsList = [
      { topic: 'Scene Safety', tips: ['Always check scene safety before approaching', 'Call 1990 for serious emergencies', 'Stay calm - your calmness helps injured person'] },
      { topic: 'Assessment', tips: ['Check responsiveness by tapping and shouting', 'Look for medical alert jewelry', 'Check breathing by looking, listening, feeling'] },
      { topic: 'Bleeding Control', tips: ['Apply firm pressure with clean cloth', 'Do not peek - keep pressure until bleeding stops', 'Elevate injured area above heart level'] },
      { topic: 'CPR Basics', tips: ['Push hard and fast on center of chest', 'At least 2 inches deep, 100-120 per minute', 'Continue until help arrives'] }
    ];
    
    res.json(tipsList);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

app.listen(PORT, () => {
  console.log(`First Aid Expert System Backend running on port ${PORT}`);
  console.log('Available conditions:', Object.keys(knowledgeBase));
});