const pool = require('../db/connection')

//get all department
exports.getAllDepartments = async(req,res) =>{
    try{
        const [rows] = await pool.query('SELECT * FROM Department ORDER BY');
        res.json({
            success: true,
            data: rows,
        });
    }catch(error){
        console.error('Error fetching department', error)
        res.status(500).json({
            success: false,
            error: error.message
        });
    }
}


// get department by id
exports.getAllDepartmentID =async (req,res) => {
    try{
        const {id} = req.params;
        const [rows] = await pool.query('SELECT * FROM Department WHERE id = ?', [id]);

        if(rows.lenght === 0){
            return res.status(404).json({
                success: false,
                error: 'Department Not Found'
            })
        }

        res.json({
            success: true,
            data: rows[0]
        });
    }catch(error){
        console.error('Error fetching department',error)
        res.status(500).json({
            success: false,
            error: error.message
        });
    }
}

// post create new department

exports.createDepartment = async (req,res) => {
    try{
        const {name} = req.body

        if(!name){
            return res.stauts(400).json({
                success: false,
                error: 'department name is required'
            })
        }

        const [result] = await pool.query('INSRET INTO Department (name) VALUES (?)', [name]);

        res.status(201).json({
            success: true,
            data:{
                id: result.insertId,
                name
            }
        })
    }catch(error){
        console.error('Error creating Department');
        res.status(500).json({
            success: false,
            error: error.message
        })
    }
}


// put update department
exports.updateDepartment = async (req,res) =>{
    try{
        const { id } =req.params
        const { name }  =req.body

        if(!name){
            return res.status(400).json({
                success: false,
                error: 'Department name is required'
            })
        }

        const [result] = await pool.query('UPDATE Department SET name = ?',[name,id])

        res.json({
            success: true,
            data:{
                id: parseInt(id),
                name
            }
        })
    }catch(error){
        console.error('Error updating department', error)
        res.status(500).json({
            success: false,
            error: error.message
        })
    }
}

//delete department
exports.deleteDepartment = async (req, res) =>{
    try{
        const {id } = req.params
        const [result] = await pool.query('DELETE FROM Department WHERE id = ?',[id])

        if(result.affectedRows === 0){
            return res.status(404).json({
                success: false,
                error: 'Department not found'
            })
        }

        res.json({
            success: true,
            message: 'deleted'
        })
    }
    catch(error){
        console.error('error deleting department')
        res.status(500).json({
            success: false,
            error: error.message
        })
    }
}