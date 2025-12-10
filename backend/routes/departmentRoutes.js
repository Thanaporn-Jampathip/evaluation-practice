const express = require('express');
const router = express.Router();
const departmentController = require('../controllers/departmentController')


//get all department
router.get('/',departmentController.getAllDepartments)

//get department by id
router.get('/:id',departmentController.getAllDepartmentID)

//create department
router.post('/', departmentController.createDepartment)

//update department
router.put('/:id', departmentController.updateDepartment)

//delete department
router.delete('/:id' , departmentController.deleteDepartment)

module.exports=router;