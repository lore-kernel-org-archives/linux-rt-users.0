Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460953;
	b=lnbr0STjvX70xfR01HSvBgoGOuO3wPd+yX4TNnbYBjvMq9MM1MM/oS5anF23OGobPogJ
	 mrrmRZzRlW0ttjOrgZ7ot9AxqGRgYo6SJyIvd0hTvJzLVFNeKoSSJcrJMErLdMWOYaCUt
	 LRtf/K4g5yvL6suEfr6JGJNeyhmlU/noqghyGdx/BwZMkmUZXCIxZYe4FpjVVx85/NweL
	 BnAvXvpX+qSL7+hSwJmcnqNLfUspqaIeZtWYDrOwON+6DS0sFHal3I0BN0n1UmGLAXb8s
	 MbyFNe3dr90kJW8RQgDdiTcRr9rh9Jzeo4wP9rQSi5MZz7ulLUF5c7cBsA0SltnS4Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MY3hUcNEyOOPaYipWsvh31J1gkcKm98upSqtmbaKhRs=;
	b=0WWMQvITQzCTXH1voCV8GMfXIE3tCKeaMB3FambmHEu/ueIidFdrAWVMxBwarbXyxXmz
	 gMh0RSKAmZhl7XSdYxlJ1nNNCXwF90Rm0JbMTpOOTuFOO5lOpo0FWQdgoPDioyrf4iI/d
	 fhaDmBvovRJs9zlScUvZttuTI69FdFc1jxRshYhxsFHP/m7mnb4/EYe72s0+iIo9b8o00
	 1miXalyW60BaQ4yirazilNIp9mR73RCQBL8AOVJ4pu1+Oi+1I6g2SS8f1YoWDQPuG0D4c
	 CUhpRXA9GSpT1CBBYYvSUix51vbeKCfdAj01VxQOFGjS7h66p1mwY4puNvyC1M1w9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWJa+Z6x;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE462606A31D
	for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 22:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE462606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWJa+Z6x
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56026665960so2085091cf.2
        for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 14:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797460952; x=1798065752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MY3hUcNEyOOPaYipWsvh31J1gkcKm98upSqtmbaKhRs=;
        b=yWJa+Z6xr/o1FAFtaJiCQmYHI9xaDeBrOc6odUZUbmuF56Af68fm03UJwrKX31xqK4
         GbZoVd95uExvL+zAGcvhDBgHuBN9HmIBQ5xrzerPv+H2P34NrpZ+qTQ5KYxrzM2MkBlN
         mUNFuZ4xyDViz6q5uJ97MQCbYYOKidA4iIGcrr9RNnlEMiNjkcm+Mx15PKtytOf7w0sx
         HnJXoMaDjgZ49Vo3gJe8DT3JEMRuU4OWSptvAHkDwhbBAHvbaJnE/n/bE+VuZAAvML7Z
         hj4YVQN5P8IYsrsvZqp75sMlhDOpBoY9tsdbh7N+u+bWJBfEhjKf6JDEByVDvByPoBp0
         YMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460952; x=1798065752;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MY3hUcNEyOOPaYipWsvh31J1gkcKm98upSqtmbaKhRs=;
        b=IeG9RPrKOvzYLrNCS42WIvrhG2g27FpgIMFbkIT0NwB2LwBB6Z8vh6k54TvrJqB4Wn
         /MsGw4SprFvAZk+iCeebaGj61X3IDLtCZByjcUbEet7hO5L5DxxFZQFJSuM7jnXckyFL
         sgHrHr1AXe9IJJNywVLtvY+2mgVGi0/3sTmKGrw5CVWqG53TjdPX5aYwSJSqtHpYxSgM
         CuRJXzy79i4Zli9dPmaa2vuBpGZnt0H4tF/iXTkXkUes1F3Vmicb9nV+xXmtp2qWZhGt
         SVFiQxHWdK0WVjmNi1ShIfiOZp+xsixAGl9EJXoRgvtOJJGPHPij8eDyeoCKTfacjZrQ
         Oidg==
X-Gm-Message-State: AB4q+uF2Mj32Exi17t28ol3AmVewdotnyA0/0IpbbvUFCR8WebmdExIe
	73m07124aPxe59g2BKsJRVGznELr+sJ42I5KilC6IBYxq78cywizKoeuaEkkqA==
X-Gm-Gg: AZFdTZcc/DfvAoEXNtsP9O+FzFyMaqG1g1JpDQIZRiOgQQLTJtRAtJ2qLaI1tCpECOC
	nW8VmFOZaDMBOPZOxPvGhZhNK98i+2AUpGPS3uGSlP/RUMIu4TOJCjo/2q/u5EBykR1kDFaLXAx
	N7g0OFeExmvatsFAkkVlzB24zZkxboCj/HQebkPFZvt0whyXx+cQ0L+UDM7NoPXRC9Qdf8e3ti4
	4HDe3yWJogDWzl5nCe1ouImerKQckAJQ32CR01NFVlR57F5NZmEU9ihELoYz3LGaJbV6W0ZrNgl
	8R16a9NQf2knP6mzCXj/U+NO6WVlD5JQp/b5W+ASPgm/75U9mJaTQmQV0Ym54TNmHtJZSUfhXI+
	7HMPKWV5nq5J2pIIFfQDhP8iL+MEIuUmk1328RUYsHwB7jAPrLZYzGJ3X2fbVKUiA7RswElqzft
	zuRpzcPBbrpQy1AZRbganGRD50S/sllR057dZM8iTRmmZA3KSMO/5y1Ih9InlBtsJkry7k20DAP
	q9tOo1t/RCs2yDRVWG0WQO1M5RJQfs+7rLUoR0dliu2tW0IZAk+ZvRu4SnCwM9DEXqG2zZTvrsB
	GBBKjQglRj4UpQjyDXSs8cb7uOgDd/uwjOkv+TSKRybZPvSPiFHWeKpw8ooy9dD6OxpMIAK85jU
	AU4cWMiZNaS8at+Rwgm1qCOyc
X-Received: by 2002:ac8:640e:0:b0:560:4203:6abb with SMTP id d75a77b69052e-560420373b6mr46520281cf.55.1797460951863;
        Wed, 16 Dec 2026 14:42:31 -0800 (PST)
Received: from brigit ([174.88.40.130])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b170dsm30235831cf.18.2026.12.16.14.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:42:31 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: linux-rt-users@vger.kernel.org
Cc: Luke Yang <luyang@redhat.com>
Subject: [ANNOUNCE] python-linux-procfs-0.7.5
Date: Wed, 16 Dec 2026 17:42:14 -0500
Message-ID: <20261216224214.162758-1-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pleased to announce version 0.7.5 of python-linux-procfs

Your bug reports, patches and comments are always welcome.

John Kacur

To fetch

Clone
git://git.kernel.org/pub/scm/libs/python/python-linux-procfs/python-linux-procfs.git
https://git.kernel.org/pub/scm/libs/python/python-linux-procfs/python-linux-procfs.git

Branch: main
Tag: v0.7.5

Tarballs available here
https://mirrors.edge.kernel.org/pub/software/libs/python/python-linux-procfs/

Older version tarballs are available here
https://mirrors.edge.kernel.org/pub/software/libs/python/python-linux-procfs/older


John Kacur (3):
  python-linux-procfs: Add setup.py for older distributions
  python-linux-procfs: Update CLAUDE.md after packaging cleanups
  python-linux-procfs: Create python-linux-procfs v0.7.5

Luke Yang (8):
  python-linux-procfs: Add a README.md
  python-linux-procfs: Remove the stale MANIFEST file
  python-linux-procfs: Ignore and clean build output
  python-linux-procfs: Remove dead code from setup.py
  python-linux-procfs: Add a make test target
  python-linux-procfs: Support the Python 3.9 baseline
  python-linux-procfs: Fix the Python 2 syntax in docstrings
  python-linux-procfs: Fix the license string in procfs/__init__.py

 .gitignore         |  3 +++
 CLAUDE.md          | 15 +++++++-----
 MANIFEST           |  7 ------
 Makefile           |  5 ++++
 README.md          | 60 ++++++++++++++++++++++++++++++++++++++++++++++
 procfs/__init__.py |  2 +-
 procfs/procfs.py   | 60 +++++++++++++++++++++++-----------------------
 pyproject.toml     |  5 ++--
 setup.py           | 44 ++++++++++++++++++++++++++++++++++
 9 files changed, 155 insertions(+), 46 deletions(-)
 delete mode 100644 MANIFEST
 create mode 100644 README.md
 create mode 100644 setup.py

-- 
2.56.1
