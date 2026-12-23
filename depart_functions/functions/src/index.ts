import { logger } from "firebase-functions";
import { HttpsError, onCall } from "firebase-functions/v2/https";

export const doubler = onCall((request) => {
    const nombre = request.data.nombre;
    const resultat = nombre * 2;
    logger.info(`Valeur reçue : ${nombre}, valeur calculée : ${resultat}`);
    return resultat;
});