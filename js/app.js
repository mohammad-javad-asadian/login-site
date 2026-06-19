const $ = document
const iconTxtPassword = $.querySelector('#icon_txtPassword')
const txtUser = $.querySelector('#txtUser')
const txtPassword = $.querySelector('#txtPassword')
const btnSubmit = $.querySelector('#btnSubmit')
const boxMassege = $.querySelector('#box_Massege')
const formLogin = $.querySelector('#form_login')
let bolIconPassword = false
let bolTxtUser, bolTxtPassword = false
let allData
let allPassword = []
let allUser = []


function clearTxt() {
    txtPassword.value = txtUser.value = ''
}

function getAllUser(url) {
    const request = fetch(url)
    const response = request.then(res => res.json())
    response.then(data => hasData(data))
}
getAllUser('http://127.0.0.1/api/api.php')

function showPassword() {
    if (!bolIconPassword) {
        txtPassword.setAttribute('type', 'text')
        bolIconPassword = true
        iconTxtPassword.setAttribute('stroke', '#000')
        iconTxtPassword.style.rotate = '-10deg'
        iconTxtPassword.style.scale = '1.2'
    } else {
        txtPassword.setAttribute('type', 'password')
        bolIconPassword = false
        iconTxtPassword.setAttribute('stroke', '#fff')
        iconTxtPassword.style.rotate = '0deg'
        iconTxtPassword.style.scale = '1'
    }
}

function hasData(data) {
    let dataAll = Object.entries(data)
    allData = dataAll
}

function Login(e) {
    e.preventDefault()
    Object.entries(allData).forEach((e) => allPassword.push(e[1][1].password))
    Object.entries(allData).forEach((e) => allUser.push(e[1][1].username))
    allPassword.includes(txtPassword.value) == true ? bolTxtPassword = true : bolTxtPassword = false
    allUser.includes(txtUser.value) == true ? bolTxtUser = true : bolTxtUser = false

    if (bolTxtPassword && bolTxtUser) {
        clearTxt()
        formLogin.classList.remove('flex')
        formLogin.classList.add('hidden')
        boxMassege.classList.remove('hidden')
        boxMassege.classList.add('flex')
    } else {
        clearTxt()
        alert('error is password or username')
    }
}



iconTxtPassword.addEventListener('click', showPassword)
btnSubmit.addEventListener('click', Login)