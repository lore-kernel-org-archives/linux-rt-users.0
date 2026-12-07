Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651083;
	b=dJzb0HhmgUgv3TmPZ/BBIqqpvIVuePpR/WAdLoarIKBb1BvJpW94E9pj03PHJyv5SOL7
	 UGoonKuU3QYnidEcWNOkOh3JqwvShg/XCyvfp1lbOn3sS0TiXx1fmApy4Mr7ZEzel2FMX
	 Be4op2GxSpj9wkdja2PerSyQDS0mZDaNgLHs7vwN+YtbjemLX0gok/1G0Lyl9DT7caSR1
	 QcP/jPCxFS10NFIdezczdFgVqty4XLKlhoCMi5zfQ738HukY+67Iy9u4WkCIP1WMvj9no
	 LWn8QbHYfp3XmRdtyW861gNvQ8VVMXLRiVqEmHMAi2AyNjsZcRkR+wEKbcOBpxD1uuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651083;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Scanned-By;
	bh=a26hOU7wEp8qUFx1kZQD8XJdnIptstjXDOFUSir5lgQ=;
	b=BgUzXJO+62KAn+oldmkXEwDJI0DmCzgYiH30WIAIByfpfx42buboaEW4/dNndT4oYVhB
	 bAj3YJDyTitSzQD4n0kkAVWXs7PMlvChkUA2UMsKjGt2dZcSnBZ3ta56DVBEoWFglukWB
	 ds1wn63wFh+LoGRtDVelLObqNV2MyYtA/ZF7gfTBGTs1dOr/DFtN8UnvErA+GAJhsY1zC
	 qp7gLfgCCjOifK+GLCRQR8ROmO+2zK0q1TOUQdxJHLfd6S5YHS4xgPJJxOd6PoJBgpLbG
	 DtT+eV2rbXgpOwG8ob6yS1gaaxdD/4Mi0vRPN4tNYGM1JxYe1xUhg5t+Xe+pGDOw4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gNGrco1k;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4E4606A687
	for <linux-rt-users@vger.kernel.org>; Mon,  7 Dec 2026 13:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4E4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gNGrco1k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796651081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=a26hOU7wEp8qUFx1kZQD8XJdnIptstjXDOFUSir5lgQ=;
	b=gNGrco1ke6CRZHIM4N+RZHIYZUyGL2OT6PtDO/79Q/S5xfSgZRpuLgbl9+AYoCJOX6lWA2
	PyJjL+AJmhOX9/WjSdxjMkd3bYwYgaT6MC8BTHkI3p6EwN+GPhAusyzIVDXfIS70RupoOn
	hj5Xt/nT7ds/jlMU7SmzNAhzIo8KX+c=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-674-QkBni4eqMPKCodrj-r3Xdg-1; Mon,
 7 Dec 2026 13:44:35 +0000
X-MC-Unique: QkBni4eqMPKCodrj-r3Xdg-1
X-Mimecast-MFC-AGG-ID: QkBni4eqMPKCodrj-r3Xdg_1796651074
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CAE2B1801F36;
	Mon,  7 Dec 2026 13:44:33 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id AB2D9356;
	Mon,  7 Dec 2026 13:44:32 +0000 (UTC)
Date: Mon, 7 Dec 2026 10:44:31 -0300
From: "Luis Claudio R. Goncalves" <lgoncalv@redhat.com>
To: Joseph Salisbury <jsalisbury@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-rt-users <linux-rt-users@vger.kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Carsten Emde <C.Emde@osadl.org>, John Kacur <jkacur@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Daniel Wagner <daniel.wagner@suse.com>,
	Clark Williams <williams@redhat.com>, Pavel Machek <pavel@denx.de>,
	Joseph Salisbury <josephtsalisbury@gmail.com>,
	Luis Goncalves <lgoncalv@redhat.com>
Subject: [ANNOUNCE] 5.15.226-rt108
Message-ID: <axa4P5-SMAtkg-PL@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Hello RT-list!

I'm pleased to announce the 5.15.226-rt108 stable release.

This release is just an update to the new stable 5.15.226 version and
no RT-specific changes have been made.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v5.15-rt
  Head SHA1: 9a8e4b0a82ae775f81cce451d1b1d2260aeb623c

Or to build 5.15.226-rt108 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v5.x/linux-5.15.tar.xz

  https://www.kernel.org/pub/linux/kernel/v5.x/patch-5.15.226.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/5.15/older/patch-5.15.226-rt108.patch.xz


This release has been tested under KernelCI as:

  https://dashboard.kernelci.org/tree/stable-rt/v5.15-rt-next/v5.15.226-rt108-rc1

Signing key fingerprint:

  9354 0649 9972 8D31 D464  D140 F394 A423 F8E6 7C26

All keys used for the above files and repositories can be found on the
following git repository:

   git://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Luis

