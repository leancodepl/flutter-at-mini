using System.Text.Json.Serialization;
using Microsoft.AspNetCore.Http.HttpResults;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddOpenApi();
// Make the server enforce the contract its OpenAPI document describes. By default ASP.NET Core
// also accepts numbers sent as strings (the document would then say "integer or string") and
// lets required fields be missing or null.
builder.Services.ConfigureHttpJsonOptions(options =>
{
    options.SerializerOptions.NumberHandling = JsonNumberHandling.Strict;
    options.SerializerOptions.RespectNullableAnnotations = true;
    options.SerializerOptions.RespectRequiredConstructorParameters = true;
});
builder.Services.AddSingleton<TaskStore>();

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
    app.UseSwaggerUI(options => options.SwaggerEndpoint("/openapi/v1.json", "Tasks API"));
}

var tasks = app.MapGroup("/tasks").WithTags("Tasks");

// The endpoint name becomes the operationId: the method name in the generated Dart client.
tasks.MapGet("", (TaskStore store) => store.All())
    .WithName("listTasks");

tasks.MapGet("/{id}", Results<Ok<TaskDto>, NotFound> (int id, TaskStore store) =>
        store.Find(id) is TaskDto task ? TypedResults.Ok(task) : TypedResults.NotFound())
    .WithName("getTask");

tasks.MapPost("", (CreateTaskRequest request, TaskStore store) =>
    {
        var task = store.Add(request.Title);
        return TypedResults.Created($"/tasks/{task.Id}", task);
    })
    .WithName("createTask");

tasks.MapPost("/{id}/complete", Results<Ok<TaskDto>, NotFound> (int id, TaskStore store) =>
        store.Complete(id) is TaskDto task ? TypedResults.Ok(task) : TypedResults.NotFound())
    .WithName("completeTask");

app.Run();
