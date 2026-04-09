import axios from 'axios';
const API_URL = "http://localhost:8080/api/shipments";

export const getAllShipments = () => axios.get(`${API_URL}/all`);
export const createShipment = (data) => axios.post(`${API_URL}/add`, data);
export const updateShipmentStatus = (id, status, loc) => 
    axios.put(`${API_URL}/update/${id}?status=${status}&location=${loc}`);