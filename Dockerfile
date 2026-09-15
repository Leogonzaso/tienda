#Etapa 1Ñ Compliacion
From maven:3.8.5-openjdk-17 as build
workdir /app
copy . .
RUN mvn -f pom.xml clean package -DskipTests

#Etapa 2 Creacion de la imagen final 
From openjdk:17.0.1-jdk-slim
workdir /app
copy --from=build /app/target/*.jar ./app.jar
expose 80
ENTRYPOINT ["java", "-jar","app.jar"]

