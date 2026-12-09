if (_value_ != 0.0) {
    // El editor muestra las notas desde 1; strumID dentro del shader empieza en 0.
    float laneCount = strumLineID < 0.5 ? 4.0 : 5.0;
    float centerHitCenter = clamp(floor(_center_ + 0.5) - 1.0, 0.0, laneCount - 1.0);
    float centerHitYWeight = 1.0 - abs(strumID - centerHitCenter) / laneCount;
    y += _value_ * clamp(centerHitYWeight, 0.0, 1.0);
}
