# LearNoor web demo: builds the C++ engine, then runs the Node server.
# Most free hosts can build this file directly (set the port variable PORT if the host does not).
FROM node:22-bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends g++ \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY src ./src
COPY web ./web
COPY data ./data
COPY reports ./reports

# the engine: the same C++ modules as the console program, plus web/engine/api.cpp
RUN g++ -std=c++17 -O2 -Isrc web/engine/api.cpp src/accounts.cpp src/alerts.cpp src/attendance.cpp \
        src/daily.cpp src/reports.cpp src/storage.cpp src/students.cpp -o web/engine/engine

# a clean copy of the sample data, used by DEMO_RESET_MINUTES
RUN cp -r data data-sample

ENV PORT=3000
# put the sample data back every 10 minutes (set to 0 to switch this off)
ENV DEMO_RESET_MINUTES=10
EXPOSE 3000
CMD ["node", "web/server.js"]
