# 🚑 First Aid Expert System

A comprehensive first aid guidance system built with **Prolog** knowledge base and **React** frontend, providing emergency medical assistance based on American Red Cross guidelines.

## 🚨 **IMPORTANT DISCLAIMER**

⚠️ **This system provides general first aid guidance only**
- Always call **1990** for life-threatening emergencies
- Does not replace professional medical care or training
- Use only as a supplementary guide
- In doubt, seek immediate medical attention

## 🏗️ **System Architecture**

```
React Frontend ↔ Node.js Backend ↔ Prolog Knowledge Base
```

- **Frontend**: React.js user interface
- **Backend**: Node.js API server
- **Knowledge Base**: Prolog facts and rules (25 conditions, 15 tip categories)

## 📁 **Project Structure**

```
First_Aid_ExpertSystem/
├── backend/                    # Backend Server & Prolog
│   ├── knowledge_base.pl      # Prolog medical knowledge
│   ├── main.pl               # Prolog interface
│   ├── server.js             # Node.js API server
│   └── package.json          # Backend dependencies
├── frontend/                  # React Frontend
│   ├── src/
│   │   ├── App.js            # Main React component
│   │   ├── index.js          # React entry point
│   │   └── index.css         # Styles
│   └── package.json          # Frontend dependencies
├── README.md                 # This file
├── TEST_CASES.md            # Test scenarios
└── USER_GUIDE.md            # Detailed usage guide
```

## 🚀 **Quick Start**

### Prerequisites
- Node.js (v14 or higher)
- npm or yarn

### Installation & Running

**1. Install Backend Dependencies**
```bash
cd backend
npm install
```

**2. Start Backend Server**
```bash
npm start
```
*Backend runs on http://localhost:3001*

**3. Install Frontend Dependencies** (new terminal)
```bash
cd frontend
npm install
```

**4. Start Frontend**
```bash
npm start
```
*Frontend runs on http://localhost:3000*

**5. Access Application**
Open browser to **http://localhost:3000**

## 🏥 **Medical Conditions Covered**

### 💔 **Cardiac & Breathing** (5 conditions)
- Heart Attack
- Cardiac Arrest
- Choking (Adult)
- Asthma Attack
- Anaphylaxis

### 🧠 **Neurological** (3 conditions)
- Stroke
- Epileptic Seizure
- Fainting

### 🌡️ **Environmental** (4 conditions)
- Heatstroke
- Heat Exhaustion
- Hypothermia
- Frostbite

### 🩸 **Bleeding & Wounds** (5 conditions)
- Severe Bleeding
- Major Burns
- Minor Burns
- Fracture
- Sprain

### 💊 **Medical Emergencies** (4 conditions)
- Poisoning
- Diabetic Emergency
- Shock
- Allergic Reaction

### 🐍 **Bites & Stings** (3 conditions)
- Snake Bite
- Dog Bite
- Insect Sting

### 👁️ **Head & Eye** (2 conditions)
- Head Injury
- Eye Injury

### ⚡ **Severe Trauma** (4 conditions)
- Penetrating Chest Wound
- Abdominal Injury
- Drowning
- Electrocution
- Nosebleed

## 🔧 **Technical Details**

### Prolog Knowledge Base
- **25 medical conditions** with signs and treatment steps
- **13 emergency conditions** requiring immediate 1990 call
- **15 tip categories** with practical advice
- **8 organized categories** for easy navigation

### API Endpoints
```
GET /api/first-aid/:condition  # Get treatment for specific condition
GET /api/categories           # Get all medical categories
GET /api/tips                # Get first aid tips
```

### Key Features
- **Real-time Prolog integration**
- **Emergency classification**
- **Step-by-step treatment guides**
- **Mobile-responsive design**
- **Quick emergency mode**
- **Category-based browsing**

## 🧪 **Testing**

Test scenarios available in `TEST_CASES.md`:
- Heart attack simulation
- Choking emergency
- Severe bleeding
- Snake bite
- And more...

## 📖 **Usage Examples**

### Quick Emergency Mode
1. Click "Quick Emergency Diagnosis"
2. Answer yes/no questions
3. Get immediate treatment steps

### Category Browsing
1. Click "Browse by Category"
2. Select relevant category (e.g., "Heart & Breathing")
3. Choose specific condition
4. Follow treatment instructions

### First Aid Tips
1. Click "First Aid Tips"
2. Browse essential safety guidelines
3. Learn proper techniques

## 🔒 **Safety Features**

- **Emergency warnings** for critical conditions
- **1990 call reminders** for life-threatening situations
- **Step-by-step instructions** to prevent errors
- **Clear disclaimers** about system limitations

## 🛠️ **Development**

### Adding New Conditions
1. Add Prolog fact to `knowledge_base.pl`:
```prolog
first_aid(new_condition, 
    ['Sign 1', 'Sign 2'], 
    ['Step 1', 'Step 2']).
```
2. Add to appropriate category
3. Mark as emergency if needed:
```prolog
requires_immediate_1990(new_condition).
```

### Backend Development
```bash
cd backend
npm run dev  # Start with nodemon for auto-reload
```

### Frontend Development
```bash
cd frontend
npm start    # React development server
```

## 📋 **System Requirements**

- **Node.js**: v14.0.0 or higher
- **npm**: v6.0.0 or higher
- **Browser**: Modern browser with JavaScript enabled
- **Memory**: 512MB RAM minimum
- **Storage**: 100MB available space

## 🤝 **Contributing**

1. Fork the repository
2. Create feature branch (`git checkout -b feature/new-condition`)
3. Add medical condition to Prolog knowledge base
4. Test thoroughly with medical professionals
5. Submit pull request with documentation

## 📄 **License**

This project is for educational purposes. Medical information based on American Red Cross guidelines.

## 📞 **Emergency Contacts**

- **Emergency Services**: 1990
- **Poison Control**: 1-800-222-1222
- **Non-Emergency Medical**: Contact your healthcare provider

## 🔗 **Additional Resources**

- [USER_GUIDE.md](USER_GUIDE.md) - Detailed usage instructions
- [TEST_CASES.md](TEST_CASES.md) - Test scenarios and validation
- [American Red Cross](https://www.redcross.org) - Official first aid guidelines

---

**⚠️ Remember: In real emergencies, call 1990 first, then use this system for guidance while waiting for professional help.**