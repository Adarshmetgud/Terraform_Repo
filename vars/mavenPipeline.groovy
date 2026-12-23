def call(Map config = [:]) {

    def goals = config.get('goals', 'clean verify')

    echo "Starting Maven CI Pipeline"

    sh "mvn ${goals}"

    echo "Maven CI Pipeline Completed"
}
