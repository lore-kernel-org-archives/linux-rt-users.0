Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245467;
	b=I7O601EWpnCCzYqXgxCcVyU0pPFiNAmS4F3/zCcsAa+ZUDq1jDh6/Md9ihr4xHErG4Wk
	 409drDUML+SgO+zW/FgFW1I2AlmP9RinnhZkyIkp/XwVAQ1wQoFgFJHZ5leBAjsDxxEYn
	 qGHxro0xek8CxGZCINO7IUt8YjpCMoSximQCeWqdLvyZuxk5GquvWnPfAKf89mQHx/jqh
	 BfUkunflIa+7ngTY4OisQCB55ERzU1FF1h4Ruk5V59xVcz3FdURz3myvxS0/jLMCYyAnI
	 4IZkjT+3qHn/gj0vHHXTov6KJnkVrx5QM9EdxORd8wFLD19vo9FvEez2RFJdj36GIGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Q7ykkCkk10mKb6Mu4XhIaLVCfgAKnuI9qa6OiJQ0les=;
	b=hRDjQ8BM7OCAdleXzhYGJnYo6scRHxw2YbGnLEVTG5LN8QwI8XXN1uTkD87fxCaJ6S7m
	 M6whEkQzURkY7dlxwg3D9Zgt8T20ZEmCJPKu4jnwga6v6q1s/0ZI1jyCWW8le1w8/ZztD
	 C0+LHdQ7oq5ziHADdM4aNcDFZxfAfVvqXFzRRnDMkexhiIFGhcqh07Hypb0KshVN8MnTg
	 uFUNbCF3aUZILl6M5gxjVdrY2Qvjxm3c8cf0THO/51mGjMLiuI1huyNbAo5GW7DsCFrnA
	 omP4mh+i0DTaoVrB6hApdi+fuAIn0CTqwsfihb7zlVd9ZRf1HnennvqgNr04WkdbVWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUt4ZHbI;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA43606A31A
	for <linux-rt-users@vger.kernel.org>; Sat, 26 Dec 2026 00:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUt4ZHbI
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso3585287e87.1
        for <linux-rt-users@vger.kernel.org>; Fri, 25 Dec 2026 16:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245465; x=1798850265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7ykkCkk10mKb6Mu4XhIaLVCfgAKnuI9qa6OiJQ0les=;
        b=eUt4ZHbIfD42ZTR4rzhUXdgm5FojIbFVTnLtmF+MlHZFwtUBrN3aZXYY4ykozrsxkd
         Motax7e/uCkZK7hX749RWjsTdHjlelGvo7hulvWtC20eFpaORD5HTS6ykkjPAn73q1o7
         aJWc7mVe18nMQOnTxuRiQ7Z3Ro6r7QI3y0ks3oxKj5L3YYegYpI0iPRia7Ff6yWyQV1w
         Ygcc6M5zl3Ks2R7UeBJXomwBG8c1AzQaGQdGpRUAYFGHvHZczuKzIRpvEOq3nXgoAwXh
         5AroH0xZ3ci7dZY8A0Rk8wsC4wshHlhLyvyiwB4r48W04ot13WkQPXIuTvW7zfLXLS5d
         4EJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245465; x=1798850265;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7ykkCkk10mKb6Mu4XhIaLVCfgAKnuI9qa6OiJQ0les=;
        b=2YQ99PLZdzYtLK4yau06NPnuenJpqaK8iO96LeeSoBXNerxwHSQMqs+muBO9++xn8g
         5TgnJCxYr+wqZnFo2Co+fLTzQfBUyaG7qnq+deCXsLGJr1kFifVJgWGSJ/OP9ce6P1v2
         nCvwpy8fuJ2lIxuCAomT7htEOngtfgGrV0uelsIzxLR4kQeo+M08w+danmu+JEiyNVgZ
         BokufvgtpbrwH2Gp3NbnD7rAOrlFaIsbm3p1NvFWRDltIH1mbsDp8YPVNlqHd574Tiia
         wSmgA+3un3GNgFkcSUlNQAwuT5uak/bncC/7LZ+LRhnfUXWmuAKNi59qCY9igyH/Vuov
         npUw==
X-Gm-Message-State: AB4q+uG+cUxYqK7nAaFL8hCQbbAMBV9Kx92+6UfQ+opl3Dj6i3e9VoTl
	+eLkd6QjmgUZZjgcqRzGnIGP4MM/cYyZjbzRVSdD3bE7FcYR7bC/0llCsGsLAVt+edU=
X-Gm-Gg: AZFdTZdGOc5gC/b+gtScwU+DTWhiXIkzBRUea4zeN9IN2okerBnGEp1pDPlo8b4rnZg
	2ZM6P26/ISeq+5HDqm+UgYTQkU+jSI+V3YsO0XmWAMKZJyt/b/XnSs+Fmpf9nOUbXpKWs5/rh2I
	i8saLCBngyIYftxYQT4HkPcvoMdzXz0DnIqvja0pKECydR/cOvR1R9M7ooH07N1geRQ80iA36rE
	8Ft9Qgel20H7lo+TmJg5zJut1Eqk0Tnc/5NjZauLWnZQ5l5b2MCiMhKp5u+Pft9s/wO1w9oSKRY
	8BvU5HNTrsP1Q/d1r1Ozmev3eRXTmxWXs+Cdp8daTMhotrVgMzwMD1zp6IDXYMlJ5w2qGnGA7OL
	Vt20QrK9WORtrbJx+xF4aof1UaoxrEnd19yWsd1whw2cjVNmTo1058yNXrHnL48mRg/P+6b+vEV
	9EEPQnCpAnd3CriQ+I2GwyNIyz2FXPJZ0QTK0v6M7ZyyMdbDQzcAr813AroAGqWxQHpfQ75qJcM
	d4LIwJox0Z/+uO7gepXW9wGHadeh8h6XM21GWHFWlNob8uIXLbVEnLsFJ8F01kwEtmFHlPU4a26
	2gNejLR0ejSFwPP+1dofoots2gy10VOTpt1uTAYWT9bbACumHRPy+MfrkIP/YNHMjKiVUqUmQgN
	VP7oap2giakMfgrPWhDSpZCDboYQPIF1SDMFSTFCppFR+/G11s101GjBjY6qFxNsFDWOwQa7Ttd
	7VEZY5g/jUqydcdFNa
X-Received: by 2002:a05:6512:747:b0:5c5:e7b8:51b2 with SMTP id 2adb3069b0e04-5c5e7b8532amr70103e87.6.1798245465233;
        Fri, 25 Dec 2026 16:37:45 -0800 (PST)
Received: from localhost.localdomain ([176.8.6.197])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d1c4aea6sm1022782e87.37.2026.12.25.16.37.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 16:37:45 -0800 (PST)
From: Yaroslav Hryhorenko <yarik13371337@gmail.com>
To: John Kacur <jkacur@redhat.com>,
	Clark Williams <williams@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: [PATCH 0/3] rt-tests: Fix loadavg handling and an anonymous mmap()
Date: Sat, 26 Dec 2026 02:37:41 +0200
Message-ID: <20261226003744.60649-1-yarik13371337@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi John, Clark,

Here is a proper series on top of v2.11. Sorry for the late answer: your
mail went to my spam folder.

These are three small fixes that came out of porting rt-tests to QNX
8.0. They are not specific to QNX. In my first mail I wrote that nothing
changes on Linux; that was wrong for pip_stress, where the fd changes on
every platform. It is patch 1 here.

Patches 2 and 3 fix an out-of-bounds write in cyclictest and signaltest
when /proc/loadavg is missing or empty.

Every patch builds with gcc 12.2 on x86-64 and arm64 without compiler
warnings. AddressSanitizer reports the write in both programs before
patches 2 and 3 and nothing after them, and the load average is then
printed as "n/a".

I left out the QNX guards from November, because they need a
compatibility layer that is not in your tree. Would you take QNX support
with that layer in the tree, like bionic.h for Android, or should it stay
out of tree?

I wrote these patches with Claude Code, see the Assisted-by tags.

The series is also here:
  https://github.com/Fuze5k/rt-tests/tree/loadavg-fixes
and the QNX port:
  https://github.com/Fuze5k/rt-tests-qnx

Thanks,
Yaroslav

Yaroslav Hryhorenko (3):
  pip_stress: Pass -1 as the fd of the anonymous mapping
  cyclictest: Handle a missing or empty /proc/loadavg
  signaltest: Handle a missing or empty /proc/loadavg

 src/cyclictest/cyclictest.c | 12 +++++++++---
 src/pi_tests/pip_stress.c   |  2 +-
 src/signaltest/signaltest.c | 12 +++++++++---
 3 files changed, 19 insertions(+), 7 deletions(-)


base-commit: 62da2befac98f811af8e56f2b7992fb09faa33d6
-- 
2.54.0 (Apple Git-157)

