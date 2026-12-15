Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311936;
	b=1y0rs9IhgXMiM+fZHnK/Miz3F54jS+b6byV89JQhOMPBwrmBL92l0vZbz88ZN5EKrskU
	 qbPzrveQ2myuOZ2f0AK4tUbAt7FHv3OQi0dcyffj2mPYq5aRjMFSDoPZKMJbwGfbj3uqN
	 T3vEmzqnpZv7Sgo1xapW7fBPUqHHRRfcHv76+7RrBbC4X9HEDlfYYHwx9sIZl5MP+oXRO
	 yT9PTR6a6erq4CzVIXT6bYRdy/AgMedU6zVhcQW9KkFZNs8AorndRyoW7Kvqe7lW6S3wK
	 3MIVNY71xRje7K5IBwIRCILlI/jVeqPmjTrA4fGS+8aMGnLfdrhhiYU9lveiNTajS3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311936;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BqMdlwbbFQ2dbOyrU/FTnq/OKpXBGnB4hBcJjW14BSM=;
	b=V1hGZwzMQGx2KuVycdJp+d49u7893BG5oBUcQKaQd6wkHpZls0yaSWO/vbUXtRNyJ2Gl
	 zK+AIi0Qe9QxCQ9MCcDjJwLA9nYIYXOI9N61hWwAdemTjZn8OGRIWhC02xDGHX2inWOuw
	 ZGXxKnIqe4TosWuzmnp/87223sHlmS+E5O2vpm/X9BfNAv+iijbpyZXQr5HfIgacs9k65
	 BdPM89Lx6g2V8EiOEIMB9jit5MekCxL2Dw7bwa+O7OFMnUqHblc59QOsLV5affmSi9NBp
	 /+CA8rHmGvwgiT6MWZM9nK8sz2NUsGhE4R3xAGoxlchacgoAP36EMZQFNCIJi4E4icA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFCqTlte;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E89606A31D;
	Tue, 15 Dec 2026 05:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFCqTlte
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C3C51F00936;
	Tue, 15 Dec 2026 05:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311935;
	bh=BqMdlwbbFQ2dbOyrU/FTnq/OKpXBGnB4hBcJjW14BSM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jFCqTlteeSKeUrYZp2gZ+k9QmyGz3dKSp+0LWdDMSJ9cP21nqwYhZOiqM/wn/J37d
	 RfPP3X/P/cjCXAVZPwW8X6f26Q5+qXYCkRcQWW6yud0K9wpvSILtMb88CUMoY1kdDE
	 WbanfkTDb/FkgmsLyAhFoNhHe2r6cL12FErXt8/f0dL6huVhx9JWNElWIabe1B6fRN
	 wAVkQ3Xjh6Vcdi2nWk4B8Vb8L1dc7nBlql6ETcVi1v+St/zy9aMJ8bOWgIktfsZyO2
	 LC3LnunqSt901mZbsnPEIXjfzCZgSkJzjnL1UVix7QFRmah9NxLSor8+oi+WTDd/fI
	 aILKZumeuV5dw==
Date: Tue, 15 Dec 2026 06:18:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: linux-watchdog@vger.kernel.org, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 1/4] dt-bindings: watchdog: hisilicon,hi3798cv200-wdt:
 Add HiSilicon STB watchdog
Message-ID: <20261215-defiant-logical-pig-7ec58f@quoll>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
 <20261211223853.1543818-2-mmyangfl@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211223853.1543818-2-mmyangfl@gmail.com>

On Sat, Dec 12, 2026 at 06:38:44AM +0800, David Yang wrote:
> +allOf:
> +  - $ref: watchdog.yaml#
> +
> +properties:
> +  compatible:
> +    const: hisilicon,hi3798cv200-wdt
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  clock-frequency:
> +    description: Frequency of clock in Hz

clocks tell that, drop.

Best regards,
Krzysztof

