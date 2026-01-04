#!/bin/bash

# Configuration
FRAMEWORK_DIR="/Users/iskandars/Downloads/Alto_deck/performance-testing-framework"
FRONTEND_COMPOSE="docker-compose-with-frontend.yml"

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

show_help() {
    echo "Usage: ./run_framework.sh [option]"
    echo ""
    echo "Options:"
    echo "  start           Start backend services (Grafana, InfluxDB, Jenkins, SonarQube, etc.)"
    echo "  start-full      Start backend + frontend services (WebPageTest, Sitespeed.io)"
    echo "  stop            Stop all services"
    echo "  restart         Restart services"
    echo "  rebuild         Rebuild and restart services"
    echo "  status          Show status of services"
    echo "  test            Run Playwright UI health check tests"
    echo "  help            Display this help message"
}

cd "$FRAMEWORK_DIR" || exit

case "$1" in
    start)
        echo -e "${BLUE}Starting framework services...${NC}"
        docker-compose up -d
        echo -e "${GREEN}Services started successfully!${NC}"
        ;;
    start-full)
        echo -e "${BLUE}Starting full framework (with frontend tools)...${NC}"
        docker-compose -f "$FRONTEND_COMPOSE" up -d
        echo -e "${GREEN}Full framework started successfully!${NC}"
        ;;
    stop)
        echo -e "${BLUE}Stopping all services...${NC}"
        docker-compose down
        docker-compose -f "$FRONTEND_COMPOSE" down 2>/dev/null
        echo -e "${GREEN}All services stopped.${NC}"
        ;;
    restart)
        echo -e "${BLUE}Restarting services...${NC}"
        docker-compose restart
        echo -e "${GREEN}Services restarted.${NC}"
        ;;
    rebuild)
        echo -e "${BLUE}Rebuilding and restarting...${NC}"
        docker-compose pull
        docker-compose build
        docker-compose up -d
        echo -e "${GREEN}Rebuild complete.${NC}"
        ;;
    status)
        echo -e "${BLUE}Current service status:${NC}"
        docker-compose ps
        ;;
    test)
        echo -e "${BLUE}Running Playwright UI tests...${NC}"
        cd playwright && npm test
        ;;
    *)
        show_help
        ;;
esac

echo ""
echo -e "${BLUE}Service Endpoints:${NC}"
echo " - Jenkins:   http://localhost:8181"
echo " - Grafana:   http://localhost:8857"
echo " - InfluxDB:  http://localhost:8653"
echo " - SonarQube: http://localhost:9000 (or http://localhost:9001 for full mode)"
echo " - Locust:    http://localhost:8089"
