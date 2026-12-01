package com.hcl.assessment;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.PrintStream;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

final class ConsoleRunner {
    private ConsoleRunner() {}

    static String runMain(Class<?> mainClass, String input) throws Exception {
        InputStream originalInput = System.in;
        PrintStream originalOutput = System.out;
        Locale originalLocale = Locale.getDefault();
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        try (PrintStream capturedOutput = new PrintStream(output, true, StandardCharsets.UTF_8)) {
            System.setIn(new ByteArrayInputStream(input.getBytes(StandardCharsets.UTF_8)));
            System.setOut(capturedOutput);
            Locale.setDefault(Locale.GERMANY);
            mainClass.getMethod("main", String[].class).invoke(null, (Object) new String[0]);
        } finally {
            System.setIn(originalInput);
            System.setOut(originalOutput);
            Locale.setDefault(originalLocale);
        }
        return output.toString(StandardCharsets.UTF_8).replace("\r\n", "\n");
    }
}
