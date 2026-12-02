
export async function onRequestPost(context) {
  try {
    const body = await context.request.json();
    const price = Number(body.price);

    if (!Number.isFinite(price) || price <= 0) {
      return Response.json(
        { error: "Invalid product price." },
        { status: 400 }
      );
    }

    // VENDORA progressive commission formula
    const rate = 0.03 + (0.05 / (1 + price / 10000));
    const commission = Math.round(price * rate * 100) / 100;
    const sellerNet = Math.round((price - commission) * 100) / 100;

    return Response.json({
      currency: body.currency || "XAF",
      price,
      commissionRate: Number((rate * 100).toFixed(4)),
      commission,
      sellerNet
    });
  } catch {
    return Response.json(
      { error: "Unable to calculate commission." },
      { status: 400 }
    );
  }
}
