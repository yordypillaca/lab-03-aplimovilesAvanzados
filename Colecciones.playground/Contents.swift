// Almacenar nom paises y GDP
var paises = ["Perú", "Bolivia", "Chile", "Argentina", "Colombia"]
var gdp2025 = [250.0, 45.0, 320.0, 600.0, 350.0] // en billones USD
// Mostrar gdp bolivia
if let indexBolivia = paises.firstIndex(of: "Bolivia") {
    print("GDP Bolivia 2025:", gdp2025[indexBolivia])
}
// Modificar Elementos al 2026 volver al 2025
if let indexPeru = paises.firstIndex(of: "Perú") {
    gdp2025[indexPeru] = 270.0
    print("GDP Perú actualizado:", gdp2025[indexPeru])
    
    gdp2025[indexPeru] = 250.0
}
// calcular promedio y motrar gdp
var suma = 0.0
for valor in gdp2025 {
    suma += valor
}
let promedio = suma / Double(gdp2025.count)
print("Promedio GDP:", promedio)

// promedio con reduce
let promedioReduce = gdp2025.reduce(0, +) / Double(gdp2025.count)
print("Promedio con reduce:", promedioReduce)

// encontrar y mostrar gdp mas alto
if let maxGDP = gdp2025.max() {
    print("GDP más alto:", maxGDP)
}

// filtrar paises con gdp mayores a 300b y mostrar
let filtrados = zip(paises, gdp2025).filter { $0.1 > 300 }

for (pais, gdp) in filtrados {
    print("\(pais): \(gdp)")
}
// ordenado por gdp
let ordenados = zip(paises, gdp2025).sorted { $0.1 > $1.1 }

for (pais, gdp) in ordenados {
    print("\(pais): \(gdp)")
}
