Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911910;
	b=yYg7O6FYlMVnZtbTBQZA2MP2cgWqNSU0+76oMRGGZ3qyjbjn4YmO2FR7LHgRC4ayD8gp
	 uo5grRJ2jKF/wUGm0Itgrh1LPJ40QfIDJLVBAlm0TjNTEZ9GJrXA0O4t5/UgnOq5Xu5fw
	 Vr5kuYkqhCoxUTBvB1yEfn5BUtqGrYZfc6IyvOHdh1BNYvQe1PzAWhmTMthPap5ghBb4Y
	 eQikYTqfrXdiqAnogvJlszGyk7rNp5DxY+OhiswN9gVIoHlCTPebBTQkoe682FEvyhyaX
	 81frWNB24pU72oOUc+r7Kb5M44NHghJVZZ6gfloKzibhUnrVMXgAYfZEdhcTVzIXNQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911910;
	h=Received:From:Subject:Date:Message-ID:To;
	bh=sDTNqCRv3cZjLRXFMbswpHY3z6Z0ZlTIxSGvzIwdScE=;
	b=Vrj93+6+XOFlXPqaJpdiXhf4uHR6dgw2jWSq71X8XAjFuyVWxU6oawt8GTcSPN5HdfNL
	 Z0sCkIUQE4PwAEiBAge6aC1CWZahQ3uYOsf35ZRe8YfQzoY82HpBuy+kBp+h7zz7f0aOr
	 wlP1o5Id0VuiM68Svgy6MJiEZ20ood3K+Se+k2rPxIjuq5OdZoGjkNrxwUD1gQBic5HEw
	 0H9Xd/0vg3NOgoDEohQn2gzNKSIZPfhaj0etCL7vR3XfOoEs+AKwkfp2mZkKBZJVOyYLt
	 r2m7gvNfgF5OeG6C8NKetsSysbja0yn2rRxI9DMt31hLf3fnEtK1xJZVicv/oZ9Wx/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2578C606A31F;
	Sat,  2 Jan 2027 17:45:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E121F000C4;
	Sat,  2 Jan 2027 17:45:09 +0000 (UTC)
From: Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.6.167-rt89
Date: Sat, 02 Jan 2027 17:44:10 -0000
Message-ID: <179891185082.1126314.9607408433305847578@demetrius>
To: LKML <linux-kernel@vger.kernel.org>,linux-rt-users <linux-rt-users@vger.kernel.org>,Steven Rostedt <rostedt@goodmis.org>,Thomas Gleixner <tglx@linutronix.de>,Carsten Emde <C.Emde@osadl.org>,John Kacur <jkacur@redhat.com>,Sebastian Andrzej Siewior <bigeasy@linutronix.de>,Daniel Wagner <daniel.wagner@suse.com>,Tom Zanussi <tom.zanussi@linux.intel.com>,Clark Williams <williams@redhat.com>,Pavel Machek <pavel@denx.de>,Joseph Salisbury <joseph.salisbury@oracle.com>,Luis Claudio R. Goncalves <lgoncalv@redhat.com>,Stable RT List <stable-rt@vger.kernel.org>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list

Hello RT-list!

I'm pleased to announce the 6.6.167-rt89 stable release.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v6.6-rt
  Head SHA1: 5ac8ea66c2b497bb776d766a51635290f58a1368

Or to build 6.6.167-rt89 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.6.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.6.167.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.6/patch-6.6.167-rt89.patch.xz


Enjoy!
Clark
