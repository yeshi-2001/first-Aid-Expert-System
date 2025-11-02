import React, { useState, useEffect } from 'react';
import { Heart, Phone, AlertTriangle, CheckCircle, ArrowLeft, Brain, Thermometer, Droplet, Pill, Bug, Eye } from 'lucide-react';

const API_BASE = 'http://localhost:3001/api';

const App = () => {
  const [currentView, setCurrentView] = useState('disclaimer');
  const [diagnosis, setDiagnosis] = useState(null);
  const [conditionData, setConditionData] = useState(null);
  const [categories, setCategories] = useState([]);
  const [loading, setLoading] = useState(false);

  // Fetch condition data from Prolog backend
  const fetchConditionData = async (condition) => {
    setLoading(true);
    try {
      const response = await fetch(`${API_BASE}/first-aid/${condition}`);
      const data = await response.json();
      setConditionData({
        name: condition.replace('_', ' ').replace(/\b\w/g, l => l.toUpperCase()),
        critical: data.critical,
        signs: data.signs,
        steps: data.steps
      });
    } catch (error) {
      console.error('Error fetching condition data:', error);
    }
    setLoading(false);
  };

  // Fetch categories from Prolog backend
  const fetchCategories = async () => {
    try {
      const response = await fetch(`${API_BASE}/categories`);
      const data = await response.json();
      setCategories(data);
    } catch (error) {
      console.error('Error fetching categories:', error);
    }
  };

  useEffect(() => {
    if (currentView === 'category') {
      fetchCategories();
    }
  }, [currentView]);

  useEffect(() => {
    if (diagnosis) {
      fetchConditionData(diagnosis);
    }
  }, [diagnosis]);

  const categoryIcons = {
    1: Heart, 2: Brain, 3: Thermometer, 4: Droplet, 5: Pill, 6: Bug, 7: Eye, 8: AlertTriangle
  };

  const Disclaimer = () => (
    <div style={{ minHeight: '100vh', display: 'flex', alignItems: 'center', justifyContent: 'center', padding: '20px' }}>
      <div className="card" style={{ maxWidth: '600px', textAlign: 'center' }}>
        <div style={{ background: '#D97706', color: 'white', padding: '20px', borderRadius: '12px', marginBottom: '24px' }}>
          <AlertTriangle size={48} style={{ margin: '0 auto 12px' }} />
          <h2 style={{ fontSize: '24px', fontWeight: '700', marginBottom: '8px' }}>Important Disclaimer</h2>
        </div>
        
        <div style={{ background: '#FEF2F2', border: '2px solid #DC2626', borderRadius: '8px', padding: '16px', marginBottom: '20px' }}>
          <h3 style={{ color: '#DC2626', fontWeight: '700', marginBottom: '8px' }}>🚨 For Life-Threatening Emergencies</h3>
          <p style={{ color: '#7F1D1D', marginBottom: '8px' }}>Call <strong>1990</strong> immediately if person is:</p>
          <ul style={{ textAlign: 'left', color: '#7F1D1D', paddingLeft: '20px' }}>
            <li>Not breathing or struggling to breathe</li>
            <li>Unconscious or unresponsive</li>
            <li>Having severe chest pain</li>
            <li>Bleeding heavily</li>
          </ul>
        </div>

        <div style={{ textAlign: 'left', marginBottom: '24px', color: '#374151' }}>
          <p style={{ marginBottom: '8px' }}>• This system provides general first aid guidance only</p>
          <p style={{ marginBottom: '8px' }}>• It does not replace professional medical care</p>
          <p style={{ marginBottom: '8px' }}>• Always seek medical attention for serious injuries</p>
          <p>• Information based on American Red Cross guidelines</p>
        </div>

        <button onClick={() => setCurrentView('main')} className="btn-primary" style={{ width: '100%', padding: '16px' }}>
          I Understand - Continue
        </button>
      </div>
    </div>
  );

  const Header = () => (
    <header style={{ background: 'white', borderBottom: '3px solid #DC2626', padding: '16px 0', position: 'sticky', top: 0, zIndex: 50 }}>
      <div style={{ maxWidth: '1200px', margin: '0 auto', padding: '0 20px', display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '12px' }}>
          <div style={{ background: '#DC2626', padding: '8px', borderRadius: '8px' }}>
            <Heart color="white" size={28} />
          </div>
          <div>
            <h1 style={{ fontSize: '20px', fontWeight: '700', color: '#111827' }}>First Aid Expert System</h1>
            <p style={{ fontSize: '12px', color: '#6B7280' }}>American Red Cross Guidelines</p>
          </div>
        </div>
        <a href="tel:1990" className="btn-emergency" style={{ display: 'flex', alignItems: 'center', gap: '8px' }}>
          <Phone size={20} />
          <span>Call 1990</span>
        </a>
      </div>
    </header>
  );

  const MainMenu = () => (
    <div>
      <Header />
      <div style={{ maxWidth: '800px', margin: '40px auto', padding: '0 20px' }}>
        <div className="card" style={{ textAlign: 'center', marginBottom: '32px' }}>
          <h2 style={{ fontSize: '32px', fontWeight: '700', color: '#DC2626', marginBottom: '16px' }}>🚑 Emergency First Aid</h2>
          <p style={{ fontSize: '18px', color: '#6B7280' }}>Professional medical guidance for emergency situations</p>
        </div>

        <div style={{ display: 'grid', gap: '16px' }}>
          <button onClick={() => setCurrentView('quick')} className="btn-emergency" style={{ width: '100%', padding: '20px', fontSize: '20px' }}>
            🚨 Quick Emergency Diagnosis
          </button>
          <button onClick={() => setCurrentView('category')} className="btn-primary" style={{ width: '100%', padding: '16px', fontSize: '18px' }}>
            📋 Browse by Category
          </button>
          <button onClick={() => setCurrentView('tips')} className="btn-secondary" style={{ width: '100%', padding: '16px', fontSize: '18px' }}>
            💡 First Aid Tips
          </button>
        </div>
      </div>
    </div>
  );

  const QuickEmergency = () => {
    const [step, setStep] = useState(1);

    const handleAnswer = (answer, condition) => {
      if (answer === 'yes') {
        setDiagnosis(condition);
        setCurrentView('treatment');
      } else {
        setStep(step + 1);
      }
    };

    return (
      <div>
        <Header />
        <div style={{ maxWidth: '600px', margin: '40px auto', padding: '0 20px' }}>
          <div className="card" style={{ background: '#DC2626', color: 'white', textAlign: 'center', marginBottom: '24px' }}>
            <AlertTriangle size={32} style={{ margin: '0 auto 12px' }} />
            <h2 style={{ fontSize: '24px', fontWeight: '700' }}>Quick Emergency Mode</h2>
            <p>Answer quickly with Yes or No</p>
          </div>

          {step === 1 && (
            <div className="card">
              <h3 style={{ fontSize: '20px', fontWeight: '600', marginBottom: '20px' }}>1. Is the person NOT breathing normally?</h3>
              <div style={{ display: 'flex', gap: '12px' }}>
                <button onClick={() => handleAnswer('yes', 'cardiac_arrest')} className="btn-emergency" style={{ flex: 1, padding: '16px' }}>YES</button>
                <button onClick={() => handleAnswer('no')} className="btn-secondary" style={{ flex: 1, padding: '16px' }}>NO</button>
              </div>
            </div>
          )}

          {step === 2 && (
            <div className="card">
              <h3 style={{ fontSize: '20px', fontWeight: '600', marginBottom: '20px' }}>2. Is there severe bleeding that won't stop?</h3>
              <div style={{ display: 'flex', gap: '12px' }}>
                <button onClick={() => handleAnswer('yes', 'severe_bleeding')} className="btn-emergency" style={{ flex: 1, padding: '16px' }}>YES</button>
                <button onClick={() => handleAnswer('no')} className="btn-secondary" style={{ flex: 1, padding: '16px' }}>NO</button>
              </div>
            </div>
          )}

          {step === 3 && (
            <div className="card">
              <h3 style={{ fontSize: '20px', fontWeight: '600', marginBottom: '20px' }}>3. Are they experiencing severe chest pain?</h3>
              <div style={{ display: 'flex', gap: '12px' }}>
                <button onClick={() => handleAnswer('yes', 'heart_attack')} className="btn-emergency" style={{ flex: 1, padding: '16px' }}>YES</button>
                <button onClick={() => handleAnswer('no')} className="btn-secondary" style={{ flex: 1, padding: '16px' }}>NO</button>
              </div>
            </div>
          )}

          {step === 4 && (
            <div className="card">
              <h3 style={{ fontSize: '20px', fontWeight: '600', marginBottom: '20px' }}>4. Are they unconscious or unresponsive?</h3>
              <div style={{ display: 'flex', gap: '12px' }}>
                <button onClick={() => handleAnswer('yes', 'stroke')} className="btn-emergency" style={{ flex: 1, padding: '16px' }}>YES</button>
                <button onClick={() => setCurrentView('category')} className="btn-secondary" style={{ flex: 1, padding: '16px' }}>NO - Browse Categories</button>
              </div>
            </div>
          )}

          <button onClick={() => setCurrentView('main')} className="btn-secondary" style={{ marginTop: '20px' }}>
            <ArrowLeft size={16} style={{ marginRight: '8px' }} />
            Back to Main
          </button>
        </div>
      </div>
    );
  };

  const CategoryMenu = () => {
    const [selectedCategory, setSelectedCategory] = useState(null);

    if (selectedCategory) {
      const category = categories.find(cat => cat.id === selectedCategory);
      return (
        <div>
          <Header />
          <div style={{ maxWidth: '800px', margin: '40px auto', padding: '0 20px' }}>
            <h2 style={{ fontSize: '28px', fontWeight: '700', textAlign: 'center', marginBottom: '32px' }}>{category.name}</h2>
            
            <div style={{ display: 'grid', gap: '16px', marginBottom: '32px' }}>
              {category.conditions.map((condition, idx) => (
                <div key={idx} className="card" style={{ cursor: 'pointer' }} onClick={() => { setDiagnosis(condition); setCurrentView('treatment'); }}>
                  <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
                    <h3 style={{ fontSize: '18px', fontWeight: '600' }}>{condition.replace('_', ' ').replace(/\b\w/g, l => l.toUpperCase())}</h3>
                  </div>
                </div>
              ))}
            </div>

            <button onClick={() => setSelectedCategory(null)} className="btn-secondary">
              <ArrowLeft size={16} style={{ marginRight: '8px' }} />
              Back to Categories
            </button>
          </div>
        </div>
      );
    }

    return (
      <div>
        <Header />
        <div style={{ maxWidth: '1000px', margin: '40px auto', padding: '0 20px' }}>
          <h2 style={{ fontSize: '28px', fontWeight: '700', textAlign: 'center', marginBottom: '32px' }}>Select Emergency Category</h2>
          
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(300px, 1fr))', gap: '20px', marginBottom: '32px' }}>
            {categories.map(category => {
              const Icon = categoryIcons[category.id] || Heart;
              return (
                <div key={category.id} className="card" style={{ cursor: 'pointer' }} onClick={() => setSelectedCategory(category.id)}>
                  <div style={{ display: 'flex', alignItems: 'center', gap: '12px', marginBottom: '12px' }}>
                    <div style={{ background: '#F3F4F6', padding: '8px', borderRadius: '8px' }}>
                      <Icon size={24} color="#374151" />
                    </div>
                    <h3 style={{ fontSize: '18px', fontWeight: '600' }}>{category.name}</h3>
                  </div>
                  <div style={{ color: '#6B7280', fontSize: '14px' }}>
                    {category.conditions.map((condition, idx) => (
                      <div key={idx} style={{ marginBottom: '4px' }}>{condition.replace('_', ' ').replace(/\b\w/g, l => l.toUpperCase())}</div>
                    ))}
                  </div>
                </div>
              );
            })}
          </div>

          <button onClick={() => setCurrentView('main')} className="btn-secondary">
            <ArrowLeft size={16} style={{ marginRight: '8px' }} />
            Back to Main
          </button>
        </div>
      </div>
    );
  };

  const TreatmentView = () => {
    if (loading || !conditionData) {
      return (
        <div>
          <Header />
          <div style={{ maxWidth: '800px', margin: '40px auto', padding: '0 20px', textAlign: 'center' }}>
            <div className="card">
              <p>Loading treatment information...</p>
            </div>
          </div>
        </div>
      );
    }
    
    const condition = conditionData;
    
    return (
      <div>
        <Header />
        <div style={{ maxWidth: '800px', margin: '40px auto', padding: '0 20px' }}>
          <div className="card" style={{ background: '#2563EB', color: 'white', textAlign: 'center', marginBottom: '24px' }}>
            <h1 style={{ fontSize: '32px', fontWeight: '700', marginBottom: '8px' }}>{condition.name}</h1>
            <p style={{ fontSize: '16px', opacity: 0.9 }}>First Aid Instructions - Follow Carefully</p>
          </div>

          {condition.critical && (
            <div className="card pulse" style={{ background: '#FEF2F2', border: '2px solid #DC2626', marginBottom: '24px' }}>
              <div style={{ display: 'flex', alignItems: 'center', gap: '12px', marginBottom: '12px' }}>
                <Phone color="#DC2626" size={24} />
                <h2 style={{ fontSize: '20px', fontWeight: '700', color: '#DC2626' }}>CALL 1990 IMMEDIATELY</h2>
              </div>
              <p style={{ color: '#7F1D1D' }}>This is a life-threatening emergency. Call for professional help before or while performing first aid.</p>
            </div>
          )}

          <div className="card" style={{ marginBottom: '24px' }}>
            <h2 style={{ fontSize: '20px', fontWeight: '600', marginBottom: '16px', display: 'flex', alignItems: 'center', gap: '8px' }}>
              <AlertTriangle color="#D97706" size={24} />
              Recognition Signs
            </h2>
            <ul style={{ listStyle: 'none', padding: 0 }}>
              {condition.signs.map((sign, idx) => (
                <li key={idx} style={{ display: 'flex', alignItems: 'flex-start', gap: '12px', marginBottom: '8px' }}>
                  <CheckCircle color="#059669" size={20} style={{ marginTop: '2px', flexShrink: 0 }} />
                  <span>{sign}</span>
                </li>
              ))}
            </ul>
          </div>

          <div className="card" style={{ marginBottom: '24px' }}>
            <h2 style={{ fontSize: '20px', fontWeight: '600', marginBottom: '16px' }}>First Aid Steps</h2>
            <div>
              {condition.steps.map((step, idx) => (
                <div key={idx} style={{ display: 'flex', gap: '16px', marginBottom: '16px' }}>
                  <div style={{ background: '#2563EB', color: 'white', width: '32px', height: '32px', borderRadius: '50%', display: 'flex', alignItems: 'center', justifyContent: 'center', fontWeight: '700', flexShrink: 0 }}>
                    {idx + 1}
                  </div>
                  <p style={{ fontSize: '16px', lineHeight: '1.6', paddingTop: '4px' }}>{step}</p>
                </div>
              ))}
            </div>
          </div>

          <div style={{ display: 'flex', gap: '12px' }}>
            <button onClick={() => setCurrentView('main')} className="btn-secondary" style={{ flex: 1 }}>
              <ArrowLeft size={16} style={{ marginRight: '8px' }} />
              Back to Main
            </button>
            <button onClick={() => window.print()} className="btn-primary" style={{ flex: 1 }}>
              Print Instructions
            </button>
          </div>
        </div>
      </div>
    );
  };

  const TipsView = () => (
    <div>
      <Header />
      <div style={{ maxWidth: '800px', margin: '40px auto', padding: '0 20px' }}>
        <h2 style={{ fontSize: '28px', fontWeight: '700', textAlign: 'center', marginBottom: '32px' }}>Essential First Aid Tips</h2>
        
        <div style={{ display: 'grid', gap: '20px', marginBottom: '32px' }}>
          <div className="card">
            <h3 style={{ fontSize: '20px', fontWeight: '600', marginBottom: '12px', color: '#DC2626' }}>🛡️ Scene Safety</h3>
            <ul style={{ color: '#374151', lineHeight: '1.6' }}>
              <li>Always check scene safety before approaching</li>
              <li>Call 1990 for serious emergencies immediately</li>
              <li>Stay calm - your calmness helps the injured person</li>
              <li>Use protective gloves when available</li>
            </ul>
          </div>

          <div className="card">
            <h3 style={{ fontSize: '20px', fontWeight: '600', marginBottom: '12px', color: '#2563EB' }}>🔍 Checking the Person</h3>
            <ul style={{ color: '#374151', lineHeight: '1.6' }}>
              <li>Tap shoulders and shout "Are you okay?"</li>
              <li>Look for medical alert jewelry</li>
              <li>Check breathing by looking, listening, feeling</li>
              <li>Look for all injuries, not just obvious ones</li>
            </ul>
          </div>

          <div className="card">
            <h3 style={{ fontSize: '20px', fontWeight: '600', marginBottom: '12px', color: '#059669' }}>🩸 Bleeding Control</h3>
            <ul style={{ color: '#374151', lineHeight: '1.6' }}>
              <li>Apply firm pressure with clean cloth</li>
              <li>Do not peek - keep pressure until bleeding stops</li>
              <li>Add more dressings if blood soaks through</li>
              <li>Elevate injured area above heart level</li>
            </ul>
          </div>

          <div className="card">
            <h3 style={{ fontSize: '20px', fontWeight: '600', marginBottom: '12px', color: '#D97706' }}>💓 CPR Basics</h3>
            <ul style={{ color: '#374151', lineHeight: '1.6' }}>
              <li>Push hard and fast on center of chest</li>
              <li>At least 2 inches deep, 100-120 per minute</li>
              <li>Allow complete chest recoil between compressions</li>
              <li>Continue until help arrives</li>
            </ul>
          </div>
        </div>

        <button onClick={() => setCurrentView('main')} className="btn-secondary">
          <ArrowLeft size={16} style={{ marginRight: '8px' }} />
          Back to Main
        </button>
      </div>
    </div>
  );

  return (
    <div style={{ minHeight: '100vh', background: '#F9FAFB' }}>
      {currentView === 'disclaimer' && <Disclaimer />}
      {currentView === 'main' && <MainMenu />}
      {currentView === 'quick' && <QuickEmergency />}
      {currentView === 'category' && <CategoryMenu />}
      {currentView === 'treatment' && <TreatmentView />}
      {currentView === 'tips' && <TipsView />}
    </div>
  );
};

export default App;