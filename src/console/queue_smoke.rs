use laravel::console::{Console, command};
use laravel::queue::{Queueable, job};

/// Dispatch a harmless job to verify that a worker is consuming the default queue.
#[command("queue:smoke")]
async fn queue_smoke(marker: String, console: &mut Console) -> laravel::Result<()> {
    QueueSmoke { marker }.dispatch().await?;
    console.success("Smoke job dispatched. Look for its marker in the worker logs.");

    Ok(())
}

#[derive(Queueable)]
struct QueueSmoke {
    marker: String,
}

#[job]
impl QueueSmoke {
    async fn handle(self) -> laravel::Result<()> {
        tracing::info!(marker = %self.marker, "Queue smoke job processed");

        Ok(())
    }
}
