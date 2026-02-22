// routes/absences.js
const express = require('express');
const router = express.Router();
const absencesController = require('../controllers/absences');
const { verifyToken, isAdmin } = require('../middleware/auth');

// Todos os endpoints requerem autenticação
router.use(verifyToken);

// Endpoints de ausências
router.get('/', absencesController.getAllAbsences);
router.get('/:id', absencesController.getAbsenceById);
router.post('/', absencesController.createAbsence);
router.put('/:id', absencesController.updateAbsence);
router.delete('/:id', absencesController.deleteAbsence);

// Webhook - somente acessível por administradores ou sistemas externos com chave específica
// Isso será tratado separadamente

module.exports = router;
