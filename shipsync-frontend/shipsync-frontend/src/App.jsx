import React, { useEffect, useState } from 'react';
import axios from 'axios';
import { Truck, Package, PlusCircle, RefreshCw, Send } from 'lucide-react';

function App() {
  const [shipments, setShipments] = useState([]);
  const [loading, setLoading] = useState(false);
  
  // Form State
  const [formData, setFormData] = useState({
    senderName: '',
    currentCity: ''
  });

  // 1. Logic: Fetch all shipments
  const fetchShipments = async () => {
    setLoading(true);
    try {
      const response = await axios.get('http://localhost:8080/api/shipments/all');
      setShipments(response.data);
    } catch (error) {
      console.error("Error fetching data:", error);
    } finally {
      setLoading(false);
    }
  };

  // 2. Logic: Create New Shipment (Real-time Logic)
  const handleCreateShipment = async (e) => {
    e.preventDefault();
    try {
      await axios.post('http://localhost:8080/api/shipments/add', formData);
      alert("Shipment Booked Successfully!");
      setFormData({ senderName: '', currentCity: '' }); // Reset Form
      fetchShipments(); // Refresh List Automatically
    } catch (error) {
      alert("Error booking shipment. Check if backend is running!");
    }
  };

  useEffect(() => {
    fetchShipments();
  }, []);

  return (
    <div className="min-h-screen bg-slate-50 font-sans text-slate-900">
      
      {/* HEADER SECTION */}
      <header className="bg-indigo-700 text-white shadow-2xl p-6 mb-10 border-b-4 border-indigo-900">
        <div className="max-w-6xl mx-auto flex justify-between items-center">
          <div className="flex items-center gap-4">
            <div className="bg-white p-2 rounded-lg text-indigo-700 shadow-inner">
              <Truck size={32} />
            </div>
            <h1 className="text-3xl font-extrabold tracking-tight">ShipSync <span className="font-light opacity-80 italic">Pro</span></h1>
          </div>
          <button 
            onClick={fetchShipments}
            className="flex items-center gap-2 bg-indigo-600 hover:bg-indigo-500 px-4 py-2 rounded-full transition-all active:scale-95"
          >
            <RefreshCw size={18} className={loading ? 'animate-spin' : ''} /> Refresh
          </button>
        </div>
      </header>

      <main className="max-w-6xl mx-auto grid md:grid-cols-3 gap-8 px-4">
        
        {/* LEFT COLUMN: BOOKING FORM */}
        <section className="bg-white p-6 rounded-2xl shadow-lg border border-slate-200 h-fit">
          <h2 className="text-xl font-bold mb-6 flex items-center gap-2 text-indigo-700">
            <PlusCircle size={22} /> New Shipment
          </h2>
          <form onSubmit={handleCreateShipment} className="space-y-5">
            <div>
              <label className="block text-sm font-semibold text-slate-500 mb-2">Sender Name</label>
              <input 
                type="text" required
                placeholder="Ex: Sathiya"
                className="w-full p-3 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-indigo-500 outline-none transition"
                value={formData.senderName}
                onChange={(e) => setFormData({...formData, senderName: e.target.value})}
              />
            </div>
            <div>
              <label className="block text-sm font-semibold text-slate-500 mb-2">Destination City</label>
              <input 
                type="text" required
                placeholder="Ex: Coimbatore"
                className="w-full p-3 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-indigo-500 outline-none transition"
                value={formData.currentCity}
                onChange={(e) => setFormData({...formData, currentCity: e.target.value})}
              />
            </div>
            <button className="w-full bg-indigo-700 text-white py-3 rounded-xl font-bold flex items-center justify-center gap-2 hover:bg-indigo-800 shadow-lg shadow-indigo-200 transition">
              <Send size={18}/> Confirm Booking
            </button>
          </form>
        </section>

        {/* RIGHT COLUMN: RECENT SHIPMENTS LIST */}
        <section className="md:col-span-2 bg-white rounded-2xl shadow-lg border border-slate-200 overflow-hidden">
          <div className="p-6 border-b border-slate-100 flex justify-between items-center">
            <h2 className="text-xl font-bold flex items-center gap-2 text-slate-700">
              <Package size={22} /> Global Shipment Feed
            </h2>
            <span className="text-xs bg-slate-100 px-2 py-1 rounded-md font-bold text-slate-500 uppercase tracking-widest">
              Live Updates
            </span>
          </div>

          <div className="overflow-x-auto">
            <table className="w-full text-left">
              <thead className="bg-slate-50 text-slate-400 text-xs font-bold uppercase tracking-wider">
                <tr>
                  <th className="p-4">Tracking ID</th>
                  <th className="p-4">Sender</th>
                  <th className="p-4">Location</th>
                  <th className="p-4">Status</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-100">
                {shipments.length === 0 ? (
                  <tr>
                    <td colSpan="4" className="text-center p-20">
                      <p className="text-slate-400 italic font-medium">No shipments recorded yet.</p>
                      <p className="text-sm text-slate-300">Book your first parcel on the left!</p>
                    </td>
                  </tr>
                ) : (
                  shipments.map((s) => (
                    <tr key={s.id} className="hover:bg-slate-50 transition">
                      <td className="p-4 font-mono font-bold text-indigo-600 underline decoration-indigo-200 underline-offset-4">
                        {s.trackingNumber}
                      </td>
                      <td className="p-4 font-semibold text-slate-700">{s.senderName}</td>
                      <td className="p-4 text-slate-500">{s.currentCity}</td>
                      <td className="p-4">
                        <span className="bg-green-100 text-green-700 px-3 py-1 rounded-full text-xs font-black uppercase tracking-tighter shadow-sm border border-green-200">
                          {s.status}
                        </span>
                      </td>
                    </tr>
                  ))
                )}
              </tbody>
            </table>
          </div>
        </section>
      </main>
    </div>
  );
}

export default App;