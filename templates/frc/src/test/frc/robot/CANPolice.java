package frc.robot;

import static org.junit.jupiter.api.Assertions.fail;

import frc.robot.util.CANDevice;
import io.github.classgraph.ClassGraph;
import io.github.classgraph.ClassInfo;
import io.github.classgraph.FieldInfo;
import io.github.classgraph.ScanResult;
import java.util.HashMap;
import java.util.Map;
import org.junit.jupiter.api.Test;

class CANIdConflictTest {

    private record CANKey(String bus, int id) {}

    @Test
    void testNoDuplicateCANIdsAcrossProject() {
        Map<CANKey, String> seenDevices = new HashMap<>();

        try (
            ScanResult scanResult = new ClassGraph()
                .enableClassInfo()
                .enableFieldInfo()
                .enableAnnotationInfo()
                .acceptPackages("frc.robot") // Scans everything under frc.robot
                .scan()
        ) {
            for (ClassInfo classInfo : scanResult.getClassesWithFieldAnnotation(
                CANDevice.class
            )) {
                for (FieldInfo fieldInfo : classInfo.getFieldInfo()) {
                    if (fieldInfo.hasAnnotation(CANDevice.class)) {
                        CANDevice device = (CANDevice) fieldInfo
                            .getAnnotationInfo(CANDevice.class)
                            .loadClassAndInstantiate();
                        CANKey key = new CANKey(device.bus(), device.id());
                        String location =
                            classInfo.getSimpleName() +
                            "." +
                            fieldInfo.getName();

                        if (seenDevices.containsKey(key)) {
                            fail(
                                String.format(
                                    "CAN ID conflict on bus '%s' ID %d: used by both %s and %s",
                                    key.bus(),
                                    key.id(),
                                    seenDevices.get(key),
                                    location
                                )
                            );
                        }
                        seenDevices.put(key, location);
                    }
                }
            }
        }
    }
}
