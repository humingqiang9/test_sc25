// Groovy DSL Definition for Build Task
def buildTask = {
    println "Starting build process..."
    
    // Define build configuration
    def config = [
        sourceDir: 'src',
        buildDir: 'build',
        outputDir: 'dist',
        compiler: 'javac',
        version: '1.8'
    ]
    
    // Task to compile source code
    task compile {
        description = "Compile source code"
        doLast {
            println "Compiling source code from ${config.sourceDir}"
            // Simulate compilation process
            println "Compilation completed successfully"
        }
    }
    
    // Task to run tests
    task test(dependsOn: compile) {
        description = "Run unit tests"
        doLast {
            println "Running unit tests..."
            // Simulate test execution
            println "All tests passed"
        }
    }
    
    // Task to package the application
    task packageApp(dependsOn: test) {
        description = "Package the application"
        doLast {
            println "Packaging application to ${config.outputDir}"
            // Simulate packaging process
            println "Application packaged successfully"
        }
    }
    
    // Main build task
    task build(dependsOn: packageApp) {
        description = "Main build task"
        doLast {
            println "Build process completed successfully!"
        }
    }
    
    // Clean task
    task clean {
        description = "Clean build artifacts"
        doLast {
            println "Cleaning build directory..."
            // Simulate clean process
            println "Clean completed"
        }
    }
}

// Execute the build task definition
buildTask()

// Define a simple build task using a closure
def build = {
    println "Executing build..."
    // Execute build steps
    println "Build completed!"
}

// Define a task runner
def runTask(String taskName) {
    switch(taskName) {
        case 'build':
            build()
            break
        case 'clean':
            println "Cleaning project..."
            break
        case 'test':
            println "Running tests..."
            break
        default:
            println "Unknown task: ${taskName}"
    }
}

// Example usage
println "Groovy Build DSL Definition Loaded"
println "Available tasks: build, clean, test"