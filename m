Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623479;
	b=RWPbT8jhFwrxJ4btdeKbfpRYDqu/+gsUNYoU7eDGMLYh16gQZPprrO+0HjZfpEJKK9jC
	 46AFYW9kk4iPqMliEEBseRIh2xZ7SaCZpZa/cm9K9rG9b00f1KbqUqs5b3KJPpQgacvvO
	 2qCPYxJ6aoSTsiUGiqfuuHkqPYxpx9gMnzzNgCe8NcCoM2YpIe4rd1/HaBx3jd3CIwqqT
	 6AExY/vxjOhXkDcbfOswfv6ZEm3Qo2nmmv+To1icK4xSbGYlA73MUzq+AB58Pvgk/RHzT
	 c0sFQyaLG9ABTDwyXCwALXdU+Dqn1D470AflTXHxp+gikeIG61BArlbxV4qboWc8b9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623479;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=joTRgobZPBao36DJxzZrd1sop5IUrVt7D9PKPuWhumg=;
	b=NhkXcnhR2uG2pkBv/UaogrGJ70wAEfg4AXR8raoebOatULY886k48c0T9pSjYDOkMrT/
	 SA5MF+SsyDPoIrB6tONvOQW8AZ+0o+uAG7kPaaMiKDoB+MzeedRF+moatcO/hWtmJ9IDm
	 phujLjz+kEYz9PSn+fKTlmxrmhK3HE0ltV+c/C3eHZA3ssXOakwypZY1Ur61BwONkPRWp
	 unkQC51Fb7OpCnz4ivnxwAU7SPHoKoeus43MhX1MpuGcYomXadQ8LkCk9VSpdqJEYVU8X
	 8C+a5jgf9OkijKUucYU27HF7KvR/ZgcfxziopQ3Qwtx4enJG5mj0ysclj/7aV5BsbPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+9yVbec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240B8606A31D;
	Mon,  7 Dec 2026 06:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+9yVbec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF2FB1F00936;
	Mon,  7 Dec 2026 06:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623478;
	bh=joTRgobZPBao36DJxzZrd1sop5IUrVt7D9PKPuWhumg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=X+9yVbecDRWVJxyo22oVJcaTv/wjt7kvLmlCAbsv8Sw3bj417DI6Cto1VWl8pvSCd
	 zqwhLADdYW6fn1LteqFzpKdB2w/EKUVzGtFYQ8Zm6sR4+4rUjHcHtAv3VKkP2fWiIk
	 fMnbdHA8Z2epBZRBd3UjMnFgSLsakPDUBkaXHRwmK9q94Np1H5TUh1HnROeYLZvlw0
	 Ppxl6F8d11Ek+k46yAI3/9v3n0bHqgVC+Zch3flNEejxlaXQ2a99H1UvZ87vbO19eC
	 t3ysuPQh4LXiQ7pFq1tzzkBXN9I+uw027S/i9HA30I9wyE1027x5L5SanmPdrkdWVa
	 Nkvc/gR4eGZmA==
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H
 support
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-renesas-soc@vger.kernel.org, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204081949.3794-5-wsa+renesas@sang-engineering.com>
References: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
 <20261204081949.3794-5-wsa+renesas@sang-engineering.com>
Date: Mon, 07 Dec 2026 07:04:34 +0100
Message-Id: <179662347478.586375.1822387809762012786.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 09:19 +0100, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family.
> 
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> ---
>  Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
