Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797104169;
	b=AyI4p0A5CWAhg0wNvkwGti+D7Ikoi4kfWeSBLWEC7HaRldt3ZohVfzEQo0Ow3cs1oZX2
	 hTjp+J+se9M7JuvHXXjFkXoIHcL3n9Pd2eU+WFKBCA/EE04Pbm2Cm2IQojmSonjj2qi6P
	 odEGyDTx4g4KPjwXXjR9cqW/b/QQeOJ7W6TTgsBomBfrOZfBjfmxjEkTe4n0p2UoWIScW
	 6VscEYJRnHGTiKyiFkXHzs8oXzDzSr/ZSJT4J6CgvpZoWKCMUyBA9sw4o86CgGvkCxbO8
	 PiHzD76gb7KVa/WmgExaESo4SRWHzg5tNxvVtF2xMa9rV4PUL03xi4EEEl3FQlREFNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
	b=06iQpnwVz1L21eTXyM2jpZ+AES93eX7qHcbyJRGVgyyxKrE54aDAutBNaVWsktY6vgmF
	 6n0qheh5GSZu9x0uCapyfbZqd/8JFphD7PKc2Zkiqv9hYoOWPTOHIHK7C+7Rd1vg/ZufT
	 fkfbxWWSJ7CXhQiIJlxoCSnCVQqvuUktX9IzU2aIpAQtdaNeHJir6/rjPVtM38HjeIUGK
	 NN/DgXDU5T1gR17ZbAVAD44dNxW0u3S0/Qi0OrFsp/0r3iOE0GkXmWvo2NAAUBqm2keuq
	 8ggpEmO6UmVwdodRu6m4oMCQuar6HLkxSSvsHVu8plmzT7xsWutVV0l84c5XtIXUd6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivHAR7YJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8AA606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 19:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E8AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivHAR7YJ
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-847ac7ccd85so1638011a34.3
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 11:36:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797104168; cv=none;
        d=google.com; s=arc-20260327;
        b=FrR+uoxLIKy81dpWVXMSkgX7MTTpzSmbdFcjUZZP8WtC5U7QxlNHdt0V+4z66i7tWV
         mDGyqt8j3n4X4miXPUwx4T86qDPB2mW/+bIsiSUSma1TJyLpfXmlyyy+Ccs401BgWIuK
         ObCAY9x6rb3yekppL3XwfTueBQ9k2OyDpDX/gKP2b2yF+vSZGFutb70hMFOq0YjC4XnG
         Ru67puqBiG2Pb8zbDlxAGX8OhupZuPp1QNDfngnzLZZ+rK7K1GBLipTASvYPEhRpDI2j
         h6xbAvBa5pZIooV9f3ZU/Sp6l1bMQnu+LCbTtUqDgQ1idbSe4w+H3raP0bl9NxGHko2a
         Sc0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
        fh=dtiY7Er+i1UZ6De0ijg/FqJWiBnPoAlhATWqgBZVLg8=;
        b=i2pHSsn7i4Xxmk7iTBjGv/emoLHjLflWGHWBbY3egG0Qu9uqRsY3M7vo+X5L2yL0dt
         IRx5eo4o4F30NAOo6tg6twjGOy5dplZCg1I+VaFD6KkDEgvtTJbBXP0OZ800tFrkGSa6
         EVnZPC9zWsoeihFBy9Xw7yfPjqP7ubrNfk4DquhLCMjgX5AO2c98RCCu0CDeMmJhLqDT
         ONS84Rv3MEpWJ8fXaLo19MwD9pvYiAraZtp/MRE4adYdWE3UoRhXWcpQqqttwYhZDOlG
         pAScUNv+PWgskNNsNYGF1n+ePv92dbGnmnCKfvYx1niYZJHl8LJHZVSY3ffpWb6n8vli
         n9FA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797104168; x=1797708968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
        b=ivHAR7YJ37zzb3t3yYR8oEkhLRsY7fAjfcTbzR/c/7QPKVdO6XFk9NH/8PVXx6Fn8G
         /rkzqF3x3WIjutolURxt3DzVn6aB7mPQye5I1AOuiPtaa66Nfz/MiGqrn6auB0iRTmov
         7PM8s6/FazViZsOwUUQ45T8rEg/Fz+DIj9WTo8nRdDG7Ss+7Cw/WCciaGfLMNTr18LQG
         IvfPgNNPXZk8DRpr+9yrUPcYTcux4BAif7Y9EkkEHEMhJ0e/d5CkxGPdL1IB2R84Lt1A
         b2cnO8KI+YRQ/Hjv5gJ30VUeFHASmmefupCvzZdWSCh1Y66IZrE0y7V64S2hbdbuVG7c
         1hhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797104168; x=1797708968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
        b=dGtMvT5Ck1919rnHoARYb5icepkCzePLU97TzmcxAsbUJvTwdC8l1i0tqxvvD/IPtp
         8l1u2nWPbgbVXMIgbG0AuVS8FtspLIgjDDQp4Z1aWiD4u+HwtR5uKyS/enzQ04kU/mTH
         4XG6QwcIzDXjI0BKxceiD+Y6nc3MM1wBXCzU2Hm7auTMRVLqw/tOndQSZmF2DDwOVlA3
         1SoXz4Fubs3si/OA/OCd0/rnCe0EVEp+qHWb76dwHT29p8kDkItU7tx77tboGpdgMMFA
         +x4HnK3Ca6qnR9Rvz2zpDPpF1QQTwFcvNYSHjX8x/axqgkV0EyjwzvrRcnn8pEeSFjtY
         1SMg==
X-Forwarded-Encrypted: i=1; AL+hErEkJAKjAufwc+sI9oimDMc4fPZx1OSHVIWB93ij7Fxs0D1cUQQf1H/FCIU0v1Yq25n98GDkuZ0NrN77+DydxA==@vger.kernel.org
X-Gm-Message-State: APuU4Z81fpHbvWllvU4dWYLC8aBM8s0ZyTy9U7Os8Ze9gNsoIfzYXuoQ
	cfwMfsQ4b6lmZ1WqTbQXCy5+5TLvYvCV/dv3Gjreq++nH5M39OBdL1Jxw2fB19VTmyNpG7AvjQS
	s1e5qE5Efc1XyUbsudA18Vcu3X9Ez6Ns=
X-Gm-Gg: AZFdTZeqntLZK15Ifob1+4gCVHplKiW+1ez6B2Ar4RB3OyB2KnZJYcQ95QTw80F8B1s
	eYylNSP20epfUWGYTdHc/vNI9mpHCVVWM53LNdDVr9g1YdAnqSpudkwE64gri2nOiT5tZfya6Bt
	hG7N1UzZhGvOOyPZlRPFaQEnAq63cJGyY+GvTPTGX3YH/yKMDA1pXOQA5EU9iweDDmBGwgKCz96
	r1VojmxpdfHL0bv1UU6pPHcmEH0ccbeWAEbo/Zm5LNmp3RPlILo+vnZHlxNVMQ+Be4isnRVN7HT
	Jul+QvqC9yWAvUQzoM1xZsm6NBgClVY/tx1WAN39DmZAxaMrTaigznmMnqZ6/x8BxzweQdhFGn9
	IcCcoCVdwSKuI3T9v4DprSllWsMlDoB9gtu/1NISClO6P8//HkRr5FjrvpPfxMzP08fv8Jnws3X
	WxbKPzC/094R0=
X-Received: by 2002:a05:6808:c138:b0:572:5cdf:78d4 with SMTP id
 5614622812f47-57fea235867mr3074284b6e.66.1797104168173; Sat, 12 Dec 2026
 11:36:08 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211223853.1543818-1-mmyangfl@gmail.com> <20261211223853.1543818-3-mmyangfl@gmail.com>
 <sashiko-outbox-264713@kernel.org> <3173f4e1-73b1-4c4f-b061-45bcb29534db@roeck-us.net>
In-Reply-To: <3173f4e1-73b1-4c4f-b061-45bcb29534db@roeck-us.net>
From: David Yang <mmyangfl@gmail.com>
Date: Sun, 13 Dec 2026 03:35:32 +0800
X-Gm-Features: Aa3M54qMb8TYL3cyoHST3eS7mTEgVVu2lMWmGPqapRorDSUiU3G2fpW8uZq7-58
Message-ID: <CAAXyoMOgxv8=kVjs8v0KFT-nDiF3aTWYyjKnR=H1rbzm4Y91fw@mail.gmail.com>
Subject: Re: [PATCH v3 2/4] watchdog: histb: Add HiSilicon STB watchdog driver
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org, 
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 2:33=E2=80=AFAM Guenter Roeck <linux@roeck-us.net> =
wrote:
>
> On 12/11/26 15:00, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 5 potential
> > issues to consider:
> > - [Medium] watchdog: histb: rollover race in histb_wdt_get_timeleft()
> > - [Medium] watchdog: histb: clk_enable() in atomic histb_wdt_restart()
> >    risks deadlock
> > - [Medium] watchdog: histb: clk_unprepare() on enabled clock during
> >    nowayout unbind
> > - [Medium] watchdog: histb: double clk_disable() in histb_wdt_stop()
> >    during reboot
> > - [Medium] watchdog: histb: TOCTOU race re-arms watchdog in
> >    histb_wdt_set_timeout()
> > --
> >
>
> Too many issues reported by Sashiko for me to even look at details.
> Please evaluate and fix, or explain as comments in the code why the
> problems don't apply.
>
> Also, please consider using a less generic name for the series.
> "STB" is way too generic, and the devicetree patches suggest that this
> applies to a specific Hisilicon chip, not to all Set-Top-Boxes (assuming
> that is what "STB" is supposed to mean).
>
> Thanks,
> Guenter
>

It actually applies to all Set-Top-Boxes, only the devicetree is
trimmed to one chip per request.
