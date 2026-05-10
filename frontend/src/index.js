import React from 'react';
import ReactDOM from 'react-dom/client';
import './index.css';
import App from './App';
import reportWebVitals from './reportWebVitals';
import 'bootstrap/dist/css/bootstrap.min.css';
import { BrowserRouter } from 'react-router-dom';
import { Provider } from 'react-redux';
import {store,persistor} from './store';
import { PersistGate } from 'redux-persist/integration/react';

const API_BASE_URL = process.env.REACT_APP_API_BASE_URL || '/api';
const FEEDBACK_API_BASE_URL = process.env.REACT_APP_FEEDBACK_API_BASE_URL || API_BASE_URL;

const normalizeApiUrl = (input) => {
  if (typeof input !== 'string') {
    return input;
  }

  return input
    .replace(/^https?:\/\/localhost:8081/i, API_BASE_URL)
    .replace(/^https?:\/\/127\.0\.0\.1:8081/i, API_BASE_URL)
    .replace(/^https?:\/\/localhost:7081/i, FEEDBACK_API_BASE_URL)
    .replace(/^https?:\/\/127\.0\.0\.1:7081/i, FEEDBACK_API_BASE_URL);
};

const originalFetch = window.fetch.bind(window);
window.fetch = (input, init) => originalFetch(normalizeApiUrl(input), init);

const root = ReactDOM.createRoot(document.getElementById('root'));
root.render(
  <BrowserRouter>
  <React.StrictMode>
    <Provider store={store}>
    <PersistGate loading={null} persistor={persistor}>
    <App />
    </PersistGate>
    </Provider>  
  </React.StrictMode>
  </BrowserRouter>
);


reportWebVitals();
