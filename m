Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884605;
	b=Lir9RzR9Eaz2q89KP8X7godM/LAIp/ZPDA3NqAhnlWmDrI4XUbVG+0xjNUE9YLcbzgIF
	 tZnkWPgmgCBXXK1GZHkrdF5Oub8KovgVtmjLYcl+4eQpvMKxMM6ZItJctEHYWYgx/xqap
	 S3RJW/a3q8+LqhIb4dmq64S6HJ3UMOla/G4mVVeLyFFiRLscNtDoyTJLC+sdna68ltW91
	 k+rJPImyF7ldIXioyfp82oX6Wiuv+FO54F1F8cfGGDGecsNY1Zi0i0OztorLwcW/9undj
	 +AxgzgHjmZv5BdrkrlDhkgf9bOJV/Btph+g4hAHTuH4zpqJX2sMRLEyy+ma4t2fyEgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884605;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+MJkhgIRspja9vJrWJ4ywKnJ4A8zgqNTpa7+T1csXB0=;
	b=kNW+laB6HMQj+1e5DBHAGVMhpm8h0ymXtFcTkRMOUpaQdrqgxmjTxWQmGll3L8v0JFUH
	 De9hvdDRZJy/YyZ1iDlQYXC1s/Zz32bIATTAbmOnydiL5GUh0USyhSg3bkRiZkqQYoOMt
	 HSoE+jIAz7M5gJRV/Tn5YYuR8TRUy+3KWKWRUuWqhwINaqTdd5/8EvHYfze5zP660XB/8
	 YX4RlvQ6uSO41m0l+VgzJkQO8pXWXFLJVQp9W3fyhjGPzIWMvoZPXkLkUj9Kr+mJfOOjh
	 0iw5jyyQlWhmsaqKjdUNJ7GxmcMMrkcI/D7LCFfHTUr4U2kpoUfU1Pu+kSing0VVj8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7MqELm5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC15606A31F;
	Sat,  2 Jan 2027 10:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7MqELm5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524151F000CA;
	Sat,  2 Jan 2027 10:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884605;
	bh=+MJkhgIRspja9vJrWJ4ywKnJ4A8zgqNTpa7+T1csXB0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S7MqELm5eBqdPYAusv2+m/deGoEyz4AsOLmu/1ahwjbYwRK+w3ImVFLkPt/52f+6H
	 eHyz4yTU9uV9daWguOJTpu+5B7d6oq6G1Dyh4znzG9NNSFLHqCJKHWzAIySfR8sOCy
	 eO73mjKHxH3LM4Yz2bzjiKR+jRKy6F+4zP8/gchMQOEb7IFevHfvEIaW8PrGQG0WZ0
	 tdd3fXambFt6I1B9CxdknJqKrOn/zWF6JVuJmv4y8UsPAhQkSgPf4RlZn1vj5+8GvJ
	 5oK8xWOoRUQ6F+aFJne625r5cmi+qDDqB/n/GVj8TVQBuM0c1QMmw28ph07axhBT+k
	 Ms32KMOH4oeJQ==
Date: Sat, 2 Jan 2027 11:10:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 4/7] dt-bindings: watchdog: mediatek: Add MT6877 watchdog
Message-ID: <20270102-debonair-neat-hound-7abff3@quoll>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
 <20261231-mt6877-initial-v1-4-f92ca163cf21@erikinkinen.fi>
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
In-Reply-To: <20261231-mt6877-initial-v1-4-f92ca163cf21@erikinkinen.fi>

On Fri, Jan 01, 2027 at 01:54:22AM +0200, Erik Inkinen wrote:
> The MT6877 watchdog controls the connectivity and GPU resets in
> separate registers. The MT6589 fallback would select a single reset
> register with a different layout.
> 
> Give the MT6877 watchdog its own compatible and define the two reset
> IDs independently of the hardware bit numbers.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml   | 1 +

Please organize your work targetting subsystems correctly. See
submitting patches.

Best regards,
Krzysztof

