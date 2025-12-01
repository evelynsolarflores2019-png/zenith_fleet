# Solicita las notas al usuario
nota1 = float(input("Ingresa tu nota del primer examen: "))
nota2 = float(input("Ingresa tu nota del segundo examen: "))

# Verifica si aprueba
if nota1 >= 6 or nota2 >= 6:
    print("¡Felicitaciones! Has aprobado al menos uno de los exámenes.")
else:
    print("Lo siento, no has aprobado ninguno de los exámenes.")