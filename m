Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969950;
	b=dJYIjclFQJRR0fPwl0hdJQtw1s7JdA/n/YysS4d/CwgrHdpJQbPsFJHbtgzVncIpG8r3
	 ImR1CpCUNmFFEfEqr5U2Rn2FWDcNvg0RCrDfRzlVg8tCySAvDSMn38+cWF0sQjL3aPfUk
	 4qh1PCVfEp77H8H719sNagW/+Y+wLPHUL5OuAOwRRsWR5bJIohwLkXiX7RDyh50r8CYCU
	 Vi8DAw1Q/1jbbTxSF64yKZEhcBz7jELm0yaQSMSnCN5jfzLW6o8EHn4YXKdw6Mm5zynJb
	 0E4hpN/PYQfCtx9Nm1Zl1fXjP2TFhXPQO2wC51WQNKtgk1QddhiLMTMWLTCDFLw3LLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EtQE0j9UMrluSwwEOgaYsR4TfV7SKTYm3Z8ZsthWmSA=;
	b=ztTDC/AquqPz9RJECzIpyyQ8yuwEEsSTbRu7a+8SR1XiBazqKpQqXmFHZqWe53/oTZhP
	 dirVPxh/6YsxvmFGp445c/0mDSza+bzBC2ThDfwRh1OuPzwut9Fk5vfz/bK/VFnFJXzTK
	 mbkCe90emFVW8iwMhE7SrkMhrlzXug/L2U1PaVoxWfE6bg+OZOdoEIod0XBEgYoD/5J81
	 cowGK/YHcLbSZKE9ctwAqh5tA8OT8hhAArXwzhAV5iAUn+4606bEp5QdPI1f7t8H5Obto
	 N8ccRfKlx6PVjxOSeeqV2jUVuHspABXuNU3yxBeYEx3vKfJcbn2138K6WUXUk7DWDxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCXkZjF6;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380A2606A695
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 06:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380A2606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCXkZjF6
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so985224c88.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 22:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969949; x=1797574749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EtQE0j9UMrluSwwEOgaYsR4TfV7SKTYm3Z8ZsthWmSA=;
        b=GCXkZjF6ioedEePIEEOws2uW8u3S51lnvYYQ3mZWtSZcgLskvBX5zKCEZcd9ktjUa2
         7rRLvJevZKAHZLaa5T4h+qeIIUDG+lvPIBYhAAY6D7Yr5uZiDl9qcpNQVMZNNnDT1EBL
         orC4D9EbU7rivZPHMypiJI1qJGHIOE1upRYCium4JT+uHrgFt4Evf850YMKn6r1kkUdR
         SWm4djBb9zFuMehQXrmwWDWrm0fzeBFK05xj8y4KRlw3lxnsU65r/Kms9QHrs4nvUeC3
         7hs5Jr60Lrs2qdIe3dYJw6HpuSr4Nm22Pv8rcvItUUkOSDF5tSGdmWz84LOpq5ITDtn3
         +ALA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969949; x=1797574749;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtQE0j9UMrluSwwEOgaYsR4TfV7SKTYm3Z8ZsthWmSA=;
        b=HKi+rc79Oq+hJRAOcbJgLuDNBh0kzo2nYyFisQdCH9naKmzK6O/DTK3q8vQgOLvdEU
         G90g9WoHBNv/IF3KvrIiDRpGyM2mUDZAo9lV2kZLStC0zuYbqSJtUvyccYccaay8LetU
         z8C94svqGEPTVzCWQt9/YMzlUJIGenfq/EcYKqnL4Y8q4Gtmgv1cE0llTnblonzrfe3d
         FYhG4rL5vn6l1zXVmWtE8+6d482OLjwboUw5K9EnF7/bvKIk8tX0+Soq9viCyloEV6B2
         TI1JmvPCZqGzZr2zf2W1luPVwUaPQ26Gr2ymmXcHWofVq25Mk5lm5QT8/K5HesC9oxoP
         gmvw==
X-Forwarded-Encrypted: i=1; AL+hErEFMaoExM4XFCeZvv0D6NR32UuktKzvO31ElOQmzzf0k8D1yPo+sv/c+qzjdfuNOENE8QXyJZ4WUKgX5wHlPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGac61+rBP7DC8b0iZchur7lv0V/lsRXXh2skxU1ZJRgYlP/0Aw
	fwlku68FDl+eM+EoBaoL6tPfuLBdjwbYhKbm+yiaNhSUykQxv1Im922U
X-Gm-Gg: AZFdTZc65ylPSNKrgfsRMPcM2frGwnffYOYaPTL1kDtHCmKm/5Vf8X3dnAKsKjB+JA2
	QK4q13ltVEgSWQGPUtUUdc1RkiL5248i4WgrKxppCYisnHaPAH0bWfABswkz8GuTx7xlPf7mCZH
	crZRNjQwIoa03Xunb0HYzqU5sLJEi4yIPBR9o5aZMXKwo9oEvp6X4p688kRYyFk8CCGvS8KwcPr
	gsy8FzxjuXu9nvr5cqwo2REbZBjgtE9LImAIGaE2mhxN6DURj5YlQDXyG6Hx4JRsxhw/0A801tR
	IJlrUZ8c/JuzsCiYLEKF7Z71FOr5poqNIjmg3USEw/HksUwH0YBeBREKrmgGARs7bRrh98SvvEj
	TN9x17SaN8YVskw52kJ8QuQzwyVbaJacDTlL9ySFIo9bckv8J5jdOtpouBfDazVfmv/5AXJTL3p
	0GHQA0JyTZ5R3YKX5A/2OgGYp7apKOAgFRapHRUjZaTkp5dE2QP5PkxPys5qSxgfKTZK+tXzJzZ
	y1hOjvmKjHNvPWTjpKs9Cn3dB9+J6yklgmka3a0pzMrt3qny392SKU/I9Hwund/8JeV83d+qHJE
	zydErMd8hiyD/oahtk3o6XU5pumXj2ZyMcbsmb/L+pDZDJ3RmK1qChPbBGKWsaHdQzNkUzLvMwr
	x9CcG3J2aYN+KLl+I+uFbsKhNlT6qnwl4hPTNgBL1PcmvGGQiztBNncwxpp39ZvOiikx72vWvhw
	YXJ4jpHn1XksRF/F7C1lAXeDTYXKnKa3LUQqb+RvO4iJnfDmtTfn0qGNhraNo=
X-Received: by 2002:a05:693c:65c3:b0:389:e453:e859 with SMTP id 5a478bee46e88-389e453edc0mr925111eec.20.1796969949111;
        Thu, 10 Dec 2026 22:19:09 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460535sm2430328eec.1.2026.12.10.22.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:19:08 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v1 0/5] watchdog: orion: Armada pretimeout fixes and cleanups
Date: Thu, 10 Dec 2026 22:18:31 -0800
Message-ID: <20261211061836.888341-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Three fixes for the Armada timer events, found and tested on a Linksys
WRT3200ACM (Armada 385), followed by two cleanups.

1:   clear the expiry and TIMER1 events when stopping, so probe no longer
     takes a stale event as soon as it requests the interrupts. A stale
     expiry event panicked the board during probe.
2:   arm TIMER1 only while a pretimeout is set. With no pretimeout it
     fired with every watchdog expiry.
3:   add set_pretimeout, so a new pretimeout, including 0, takes effect
     immediately rather than at the next ping.
4:   use device_get_match_data() and drop the fallback for name-matched
     devices, which have not probed since v3.16.
5:   use devm for the clocks and the watchdog registration.

The fixes come first so that they backport without the cleanups.

On the WRT3200ACM, the driver was built out of tree against an OpenWrt
6.18 kernel. Patch 1 was tested by leaving a stale event behind and
loading the driver, patches 2-3 by watching when the pretimeout event
and the expiry interrupt arrive, and the whole series by running under
procd's watchdog daemon and by letting the watchdog reset the board.
Armada 370/375/XP, Orion and Dove are untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described above.

Rosen Penev (5):
  watchdog: orion: clear pending timer events when stopping on Armada
  watchdog: orion: arm the pretimeout timer only when a pretimeout is
    set
  watchdog: orion: apply a new pretimeout immediately
  watchdog: orion: Use device_get_match_data()
  watchdog: orion: Use devm APIs for clock and watchdog management

 drivers/watchdog/orion_wdt.c | 156 +++++++++++++++--------------------
 1 file changed, 68 insertions(+), 88 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.56.1

