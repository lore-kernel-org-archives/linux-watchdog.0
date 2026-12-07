Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665212;
	b=XHIKTlQLei/eHDc7cKbOlXd1jCsDwojY+82OTfigfsDVjZPWRlkwGwu6yfHmondH9TIq
	 nf0U83BgXQ+oSPDWmBQvTnZbqOhuNyNRlly2pMvlX4o2oD9m7JPCo4F6/RReJ1/AaACn0
	 GgN1K1fvsm9dbWeP6BNoW+h80bGnGWxUx4CaDJyC5fYM0O0GC4qns+kHX+UXRJoU/O2RR
	 YHVewI0SSNmB9b5EgKcrivXF25PntqHk6vfGejWrl2Vm0x9u+B9x5odu9r/Q8gWKqID4e
	 l0jVba/IVjl3piLnLc6l81RyKLe6Fl+cAF8QxdANNi4Pc2SL+g+mq+o+Ep/wT3VLuiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665212;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=91GQQQqW8jr9YYfHvFkMRD5WQ9t5AJu3OSRqPCmUMao=;
	b=K4YLMaWOFCdUdRJ/iMs6lMGisr3V1K5/Q9+6+/Rhtrklrk7SSTZW0irGOd1wF92J6462
	 /Y7qZK68pCSalwyYATixDTDFSMz6N6lD5eP9TTRJUX9GgbW/S5GG2Dm74TI73RWZHJZIE
	 6m/OdCNn3pN9ct74rL0kBNWNkbjgOpACHwIrWulGZW8akFRfDAhd8X6Tu5s6rXMiFMggc
	 R7V1KrdNDAPN1RdbvZ0ce03tC90ZjNq8pnbRlRDkyVi0BYfN5fuNHgDoE/nP4IDYWiyB5
	 TafBkm/3h8JRI+vbfsqI6FPlGxe9oSC56Az5/zE4oev1l959mZPvv31PrgUE9+tG4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6KZkXqQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFE7606A32F;
	Mon,  7 Dec 2026 17:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6KZkXqQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8891F00A04;
	Mon,  7 Dec 2026 17:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665211;
	bh=91GQQQqW8jr9YYfHvFkMRD5WQ9t5AJu3OSRqPCmUMao=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l6KZkXqQUukmr9ANDmNAIlzkiF4nMZH98TsK2ewpci2q9/Tqm1jdwzQs/lCn4e6l8
	 px4Cb3X/gFw2pjN1gXcJ/FCYV50eX/hrd6nhcbcb9VoYulQKCVATgtk11IGnhQEbUF
	 pWxyH/QGuvJpdxK8Vofiegj/wtADcXNXyeFB8QEeeUpPPvWIxbcRdJiT3IPksKH3+H
	 WN69USdGy1JKDTTnqFKzhCu3OjOBWF1qnC5CNacziJgL45NL6vOye4rJB+rSmqMdub
	 3AXYA/4iMc+hznUrURPdmLaRwZV72OX++XE2zcbNj8ceXlqQvJL5Ki0hllJEq6nb4k
	 g6qNtG5BhbQIg==
Date: Mon, 7 Dec 2026 11:40:09 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-arm-kernel@lists.infradead.org,
	Jiri Slaby <jirislaby@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
	Radu Rendec <radu@rendec.net>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>, linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 4/8] dt-bindings: timer: mediatek,timer: add mt6768
Message-ID: <179666520911.1401385.4472249532053976530.robh@kernel.org>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-4-abc364a2447e@protonmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-4-abc364a2447e@protonmail.com>


On Thu, 26 Nov 2026 14:39:57 +0200, Roman Vivchar wrote:
> Add a compatible string for the mt6768 systimer that is compatible with
> the mt6765.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

